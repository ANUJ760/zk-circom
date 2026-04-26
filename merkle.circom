pragma circom 2.0.0;

include "circomlib/circuits/poseidon.circom";

template MerkleTree(level) {
    signal input leaf; // The leaf node that we want to prove is part of the Merkle tree
    signal input pathElements[level]; // pathElements is an array of the sibling nodes along the path from the leaf to the root
    signal input pathIndices[level]; // pathIndices is an array of 0s and 1s indicating whether the current node is a left child (0) or a right child (1)
    signal input root; // The root of the Merkle tree that we want to compare against

    signal hashes[level + 1];
    component poseidon[level];

    hashes[0] <== leaf; // Start with the leaf node

    for (var i = 0; i < level; i++){
        poseidon[i] = Poseidon(2); // Create a Poseidon hash component that takes 2 inputs

        pathIndices[i] * (pathIndices[i] - 1) === 0; // Ensure that pathIndices[i] is either 0 or 1
        poseidon[i].inputs[0] <== hashes[i] + pathIndices[i] * (pathElements[i] - hashes[i]);
        poseidon[i].inputs[1] <== pathElements[i] + pathIndices[i] * (hashes[i] - pathElements[i]); // Depending on the path index, we either hash the current hash with the path element or the path element with the current hash
        hashes[i + 1] <== poseidon[i].out; // Update the hash to be the output of the Poseidon hash for the next iteration
    }

    hashes[level] === root; // Finally, we assert that the computed hash (which should be the root) is equal to the input root
}

component  main = MerkleTree(3); // Example with a Merkle tree of height 3 (8 leaves)
