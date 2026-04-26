# ZK First Project

Learning log for Circom and snarkjs basics.

This repo contains two circuits:

- `multiplier.circom`: proves knowledge of private factors whose product is the public output.
- `merkle.circom`: proves a leaf/path pair hashes up to a Merkle root using Poseidon.

Detailed syntax, semantic notes, and command explanations are in
[`CIRCOM_PROJECT_NOTES.md`](./CIRCOM_PROJECT_NOTES.md).

## Prerequisites

Install:

- Circom compiler
- Node.js
- snarkjs

Then install JavaScript dependencies:

```bash
npm install
```

## Merkle Circuit

Generate sample Merkle input:

```bash
npm run input:merkle
```

Compile:

```bash
npm run compile:merkle
```

Generate witness:

```bash
npm run witness:merkle
```

Check witness:

```bash
npm run check:merkle
```

## Multiplier Circuit

Compile:

```bash
npm run compile:multiplier
```
## Agent(s) used
Codex


