pragma circom 2.0.0;

template Multiplier() {
    signal input a;
    signal input b;
    signal input c_input;
    signal output c;

    c <== a * b;
    c === c_input; // This constraint ensures that the output c is equal to the input c_input, which can be used for verification.
}

component main = Multiplier();