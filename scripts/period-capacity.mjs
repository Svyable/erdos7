// Exact finite upper bounds on capacity of distinct-modulus odd families.
// Usage: node scripts/period-capacity.mjs [odd-period upper limit] (default 45045).
const cap=Number(process.argv[2]??45045);
if(!Number.isSafeInteger(cap)||cap<3||cap>1000000)throw Error("expected integer limit from 3 to 1000000");
function divisors(n){
 let d=[];for(let i=1;i*i<=n;i++)if(n%i===0){d.push(i);if(i*i!==n)d.push(n/i);}
 return d.sort((a,b)=>a-b);
}
function primePowers(n){
 let groups=[];
 for(let p=3;p*p<=n;p+=2)if(n%p===0){
  let es=[],q=1;while(n%p===0){n/=p;q*=p;es.push(q);}groups.push(es);
 }
 if(n>1)groups.push([n]);
 return groups;
}
function bounds(M){
 const N=BigInt(M),ds=divisors(M).slice(1), groups=primePowers(M);
 const raw=ds.reduce((a,d)=>a+N/BigInt(d),0n);
 const simple=new Set(groups.flat());
 let prod=1n;
 for(const es of groups){
  const D=BigInt(es.at(-1));
  const s=es.reduce((a,d)=>a+D/BigInt(d),0n);
  prod*=D-s;
 }
 const coupled=N-prod+ds.filter(d=>!simple.has(d)).reduce((a,d)=>a+N/BigInt(d),0n);
 if(coupled>raw)throw Error("CRT should refine density bound");
 return [raw,coupled];
}
const assert=(b,m)=>{if(!b)throw Error(m);};
assert(bounds(105).join()==="87,73","CRT arithmetic at 105");
let count=0,density=0,crt=0,better=[],survive=[];
for(let m=3;m<=cap;m+=2){
 count++;
 const [a,b]=bounds(m);
 if(a<BigInt(m))density++;
 if(b<BigInt(m)){
  crt++;
  if(a>=BigInt(m))better.push(m);
 }else survive.push(m);
}
console.log(JSON.stringify({periodUpperLimit:cap,oddPeriods:count,excludedByDensity:density,excludedByCRT:crt,firstTenAdditionalExclusions:better.slice(0,10),firstTenNotExcluded:survive.slice(0,10)}));
