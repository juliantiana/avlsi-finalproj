# Review Matrix

This matrix is a quick comparison aid for later drafting.
It is not the final narrative.

| ID | Paper | Theme | Evidence Quality | Impact Signal | Main Value | Main Caveat |
| --- | --- | --- | --- | --- | --- | --- |
| [1] | MCM at Minimal Hardware Cost | Strength reduction | Generated hardware flow, strong journal | Moderate and healthy for topic | Best direct fit to Parhi-style arithmetic optimization | ILP scalability and FPGA-biased cost model |
| [2] | TAPA | Task parallelism, graph-level pipelining | Broad FPGA evaluation | Strong | Shows why physical timing and communication shape throughput | Mostly FPGA-centric |
| [3] | Stream-HLS | Automatic dataflow acceleration | Conference evaluation, recent | Early but promising | Modernizes iteration-bound reasoning into scheduling automation | Very recent and adoption still forming |
| [4] | Allo | Composable accelerator design | Methodology plus benchmark evidence | Strong for age | Keeps accelerator structure explicit and maintainable | More methodology-heavy than circuit-heavy |
| [5] | Group-Vector Systolic ViT Accelerator | Structured parallelism | Concrete hardware mapping and deployment focus | Strong | Modern co-design example with high relevance to industry | Workload specificity |
| [6] | GA-MS for 5G LDPC | Standards-driven codesign | ASIC-style implementation evidence | Strong | Excellent example of hardware-aware approximation and memory design | Application-specific |
| [7] | ORBGRAND JSSC | Algorithm reframing, energy efficiency | Measured silicon-quality evidence | Strong plus strong precursor | Highest-confidence silicon anchor | Short-block scope |
| [8] | Adaptive FIR via DA and Radix Computation | Direct DSP bridge | Recent implementation paper | Modest to moderate | Closest bridge from literature survey back to FIR-style DSP hardware | Lower venue strength |

## Fast Selection Notes
If the report needs the strongest academic foundation, lean on `[1]`, `[2]`, `[4]`, `[6]`, and `[7]`.
If the report needs the strongest direct DSP flavor, lean on `[1]`, `[2]`, `[3]`, and `[8]`.
If the report needs the strongest industry-language framing, lean on `[2]`, `[5]`, `[6]`, and `[7]`.
