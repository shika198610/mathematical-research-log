const fs=require('node:fs'),assert=require('node:assert/strict');
const N=Number(process.argv[2]||420000), f=new Uint32Array(2*N+1024);
const b=__dirname+'/b399995.txt';
const ref=fs.existsSync(b)?fs.readFileSync(b,'utf8').split(/\r?\n/).filter(s=>/^\d+\s+\d+/.test(s)).map(s=>Number(s.split(/\s+/)[1])):[];
let z=0, peak=-1, vals=[];
const stats={N,ref:ref.length,records:0,parity:[0,0],targetParity:[0,0],first:null,low:[null,null,null],last:null};
for(let r=0;r<=N;r++){
 let n=0;
 for(let x=0;x<z-x;x++)n+=f[x]*f[z-x];
 if(z%2===0)n+=f[z/2]*(f[z/2]-1)/2;
 assert(Number.isSafeInteger(n)&&n<f.length);
 if(r<ref.length)assert.equal(n,ref[r]);
 if(r<=180){
  let v=0;
  for(let i=0;i<r;i++)for(let j=i+1;j<r;j++)v+=+(vals[i]+vals[j]===z);
  assert.equal(n,v);vals.push(n);
 }
 if(r>=128&&n>54&&n>peak){
  let M=0,D=0,L=0,V=0;
  for(let x=0;x<=peak;x++){
   let a=f[x],b=x<=z?f[z-x]:0;
   M+=Math.min(a,b);
   D+=+(a>b);L+=Math.max(0,a-b-1);
   V+=(a-b)**2;
   if(x>z)V+=a*a;
  }
  assert.equal(r,M+D+L);
  assert(V>=2*D+6*L);
  let margin=[2*r+2-3*M,3*L-D-2,V-r];
  const item={r,z,n,M,D,L,V,margin};
  stats.first??=item;stats.last=item;stats.records++;stats.parity[r%2]++;stats.targetParity[z%2]++;
  for(let j=0;j<3;j++)if(!stats.low[j]||margin[j]<stats.low[j].margin[j])stats.low[j]=item;
  if(Math.min(...margin)<0)throw Error(JSON.stringify(item));
  if(stats.records%300===0)fs.writeFileSync(__dirname+'/checkpoint.json',JSON.stringify(stats));
 }
 peak=Math.max(n,peak);f[n]++;z=n;
}
console.log(JSON.stringify(stats,null,2));
