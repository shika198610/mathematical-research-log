// Zero-based indexing. The tested prefix excludes the current record.
const assert = require('node:assert/strict');
const limit = Number(process.argv[2] || 400000);
const freq = new Uint32Array(2 * limit + 4);
let target = 0, high = -1, cost = 0, singles = 0, support = 0;
const first = [], minima = [null, null], parity = [0, 0], sample = [];
let checked = 0, last;
for (let r = 0; r <= limit; ++r) {
  let value = 0;
  for (let x = 0; x < target - x; ++x) value += freq[x] * freq[target - x];
  if (target % 2 === 0) {
    const half = freq[target / 2];
    value += half * (half - 1) / 2;
  }
  if (r <= 180) {
    let direct = 0;
    for (let i = 0; i < r; ++i)
      for (let j = i + 1; j < r; ++j)
        if (sample[i] + sample[j] === target) ++direct;
    assert.equal(value, direct);
    sample.push(value);
  }
  assert.ok(Number.isSafeInteger(value) && value < freq.length);
  if (value > high && value > 54) {
    let histogramCost = 0, isolated = 0, tail = 0, distinct = 0;
    for (let x = 0; x <= high; ++x) {
      const c = freq[x];
      if (!c) continue;
      ++distinct;
      if (c === 1) ++isolated;
      histogramCost += c < 3 ? c * (c - 1) / 2 : 3 * c - 6;
      tail += Math.max(c - 3, 0);
    }
    assert.equal(histogramCost, cost);
    assert.equal(isolated, singles);
    assert.equal(support, distinct);
    assert.equal(3 * support + cost, 2 * r + singles + tail);
    const margins = [5 * r - 7 * (cost + 5), 14 * (singles + 2) - 3 * r];
    last = {r, value, cost, singles, tail, positive: support - 1, margins};
    if (checked < 5) first.push(last);
    margins.forEach((m, j) => {
      if (!minima[j] || m < minima[j].margins[j]) minima[j] = last;
    });
    if (Math.min(...margins) < 0) throw Error(JSON.stringify(last));
    ++checked;
    ++parity[r % 2];
  }
  if (!freq[value]) ++support;
  cost += Math.min(3, freq[value]);
  if (freq[value] === 0) ++singles;
  if (freq[value] === 1) --singles;
  ++freq[value];
  high = Math.max(high, value);
  target = value;
}
console.log(JSON.stringify({limit, checked, parity, first, minima, last}, null, 2));
