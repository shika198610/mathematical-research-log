const N=50000,f=new Uint32Array(2*N),a=new Uint32Array(2*N),b=new Uint32Array(2*N),v=[];
let peak=-1,z=0,ct=0;
for(let r=0;r<=N;r++){
 let n=0;for(let j=0;j<z-j;j++)n+=f[j]*f[z-j];if(!(z%2))n+=f[z/2]*(f[z/2]-1)/2;
 if(n>peak&&n>54){
 let W=0,P=0,U=0,H=0; const g=c=>c<3?c*(c-1)/2:3*c-6;
 for(let x=0;x<=peak;x++){W+=g(a[x])+g(b[x]);P+=Math.min(a[x],3)*Math.min(b[x],3);U+=g(f[x]);H+=+(a[x]*b[x]>0)}
 ct++;if(P*P>r||7*(W+5+Math.floor(Math.sqrt(r)))>5*r)console.log([r,W,P,U,H,5*r-7*(W+5),Math.round(P/Math.sqrt(r)*100)/100].join(' '));
 }
 v.push(n);b[n]++;f[n]++;if(r%2){let x=v[(r-1)/2];a[x]++;b[x]--}peak=Math.max(n,peak);z=n;
}


