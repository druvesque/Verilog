// Types of modelling
//     1. Gate-level
//     2. Switch-level
//     3. Data-flow
//     4. Behavioural
//
// Modelling Styles
//     1. Top-down
//     2. Bottom-up
//
// List of gates in verilog:
//     - and, nand, or, nor, xor, xnor, not, buf
//     - notif0, notif1, bufif0, bufif1
//
// Parts of module
//     - Ports: input(net), output(net/reg), inout(net)
//     - Wires/nets
//     - Registers
//     - Logic Value System (0, 1, x, z)
//
// Verilog provides strength levels of logic state to resolve conflict b/w
// drivers of different strength. If two signals of unequal strength are
// driven on a wire, the stronger signal prevails.
//
// Numbers are represented as: <size>'<base><number>
// Default size of constants are 32 bits
//
// Format Specifiers
//     1. %d / %b / %h / %o (decimal, binary, hexadecimal, octal)
//     2. %s / %c (string, char)
//     3. %f (decimal format)
//     4. %t / %g (time, shorter for time)
//     5. %e (real number in scientific format)
//     6. %v (strength)
//     7. %m (hierarchical names)
//
// Backus Naur Form for Verilog Grammar
