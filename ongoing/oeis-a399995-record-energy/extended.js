const end = 320000;
const c = new Uint32Array(2*end+1);
const early = [];
let t = 0, record = -1, max = 0, totalSquare = 0, nRecords = 0;
const min = [{margin:Infinity},{margin:Infinity}];
for (let r=0;r<=end;r++) {
  let next=0;
  for(let x=0;2*x<=t;x++) next+=2*x===t? c[x]*(c[x]-1)/2 : c[x]*c[t-x];
  if (next>record) {
    record=next;
    if(next>54 && r<128) early.push([r,next,Math.floor(r/2)-Math.floor(next/2)-8]);
    if(r>=128 && next>54){
      nRecords++;
      let energy=0, reflected=0;
      for(let x=0;x<=max;x++) energy+=c[x]*c[x];
      if(energy!==totalSquare) throw Error("inconsistent energy");
      for(let x=-max;x<=Math.max(t,max);x++){
        const a=x<0?0:c[x]||0,b=t-x<0?0:c[t-x]||0;
        reflected+=(a-b)**2;
      }
      [5*r-64-2*energy, reflected-r].forEach((margin,i)=>{
        if(margin<min[i].margin) min[i]={r,next,t,margin,energy,reflected};
      });
    }
  }
  if(next>=c.length) throw Error("extend storage before reporting");
  totalSquare+=2*c[next]+1; c[next]++; max=Math.max(max,next); t=next;
}
console.log(JSON.stringify({lastIndex:end,recordsTested:nRecords,early,min},null,2));
