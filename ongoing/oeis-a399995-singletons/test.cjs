const assert = require('node:assert/strict');
const end = 350000, freq = new Uint32Array(2 * end);
let target=0, peak=-1, plus=0, minus=0, blocks=0, records=0, singles=0;
let first, last, minima=[null,null], tight=[0,0], parity=[0,0];
const sample=[];
for(let r=0;r<=end;r++){
  let n=0;
  for(let x=0;x<target-x;x++) n+=freq[x]*freq[target-x];
  if(target%2===0) n+=freq[target/2]*(freq[target/2]-1)/2;
  if(r<=150){
    let plain=0;
    for(let i=0;i<r;i++) for(let j=i+1;j<r;j++) if(sample[i]+sample[j]===target) ++plain;
    assert.equal(plain,n);
    sample.push(n);
  }
  assert.ok(n<freq.length && Number.isSafeInteger(n));
  if(n>peak && n>54){
    let residue=0, groups=0, unique=0;
    for(let x=0;x<=peak;x++){
      residue+=Number(freq[x]%3===1);
      groups+=Math.floor(freq[x]/4);
      unique+=Number(freq[x]===1);
    }
    assert.equal(residue,plus-minus);
    assert.equal(groups,blocks);
    assert.equal(unique,singles);
    assert.ok(residue<=groups+unique);
    const budget=Math.max(1,Math.floor(r/22)-3);
    const margin=[14*(residue+2)-3*r-14*budget,budget-blocks];
    last={r,n,plus,minus,blocks,singles,budget,margin};
    if(!first) first=last;
    for(let j=0;j<2;j++){
      if(!minima[j]||margin[j]<minima[j].margin[j]) minima[j]=last;
      if(!margin[j]) ++tight[j];
    }
    if(Math.min(...margin)<0) throw Error(JSON.stringify(last));
    records++;
    parity[r%2]++;
  }
  peak=Math.max(peak,n);
  const c=freq[n]++;
  plus+=Number(c%3===0);
  minus+=Number(c%3===1);
  blocks+=Number(c%4===3);
  singles+=Number(c===0)-Number(c===1);
  target=n;
}
console.log(JSON.stringify({end,records,first,last,minima,tight,parity},null,2));
