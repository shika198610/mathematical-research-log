const assert=require('node:assert/strict'), fs=require('node:fs');
// Independently pair two sorted copies of the published OEIS prefix.
// No frequency table and no recurrence evaluation are used here.
const t=fs.readFileSync(process.argv[2],'utf8').split(/\r?\n/).filter(x=>/^\d+\s/.test(x)).map(x=>Number(x.split(/\s+/)[1]));
let peak=-1, records=0, tight=[0,0], low=[Infinity,Infinity], argmin=[];
for(let r=0;r<t.length;r++){
 if(t[r]<=peak)continue;
 peak=t[r];
 if(r<128||peak<=54)continue;
 const a=t.slice(0,r).sort((x,y)=>x-y);
 const b=a.map(x=>t[r-1]-x).reverse();
 let i=0,j=0,M=0,D=0,L=0,last=null;
 while(i<a.length){
  if(j<b.length&&a[i]>b[j]){ j++;continue; }
  if(a[i]===b[j]){ i++;j++;M++;continue; }
  if(a[i]===last)L++;else D++;
  last=a[i++];
 }
 assert.equal(M+D+L,r);
 const margin=[2*r+2-3*M,3*L-D-2];
 margin.forEach((v,k)=>{
  assert(v>=0);
  if(v===0)tight[k]++;
  if(v<low[k]){low[k]=v;argmin[k]=r;}
 });
 records++;
}
console.log(JSON.stringify({terms:t.length,records,low,argmin,tight}));
