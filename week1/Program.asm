// --- Initialization ---
LOAD 16     // Acc = 10 (load counter)

// --- Loop starts here (Address 1) ---
LOOP:
ADD 15      // Acc = Acc + Sum
STORE 15    // Save new Sum (15)

LOAD 16     // Acc = Counter
SUB 14      // Acc = Counter - 1
STORE 16    // Save updated Counter

JZ DONE     // If Acc == 0 (Z flag is 1), exit loop!
JMP LOOP    // Else, jump back to LOOP

DONE:
HALT        // Stop execution!
