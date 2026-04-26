const circomlib = require("circomlibjs");

async function main() {
    const poseidon = await circomlib.buildPoseidon();

    function hash(a, b) {
        return poseidon.F.toString(poseidon([a, b]));
    }

    const leaf = 5;

    const h1 = hash(leaf, 6);
    const h2 = hash(7, 8);
    const h3 = hash(h1, h2);
    const root = hash(h3, 0);

    const input = {
        leaf: leaf.toString(),
        pathElements: ["6", h2, "0"],
        pathIndices: ["0", "0", "0"],
        root: root
    };

    console.log(JSON.stringify(input, null, 2));
}

main();
