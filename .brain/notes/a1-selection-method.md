# A1 Selection Method

## Question
How is the architecture choice made in Proposal A1?
Does a decision method already exist?

## Short Answer
Yes, partial methods exist.
No, there is not one universally accepted method that solves the whole problem across mixed streaming DSP graphs.

## What Is Being Chosen
For each constant-dominant stage or subgraph, choose among:
1. exact `MAC` / `DSP-slice` implementation,
2. `MCM/CSE` shift-add implementation,
3. `distributed arithmetic` implementation.

## Main Decision Factors
1. `Coefficient updateability`
If coefficients change often, exact MAC is usually favored.
If they are fixed or very slowly changing, MCM/CSE or DA becomes much more attractive.

2. `Bit width`
DA is usually more attractive at lower or moderate bit widths because LUT growth and table/storage overhead can become painful at larger widths.

3. `Number of repeated constants or structural reuse`
MCM/CSE becomes more attractive when multiple coefficients share subexpressions or have low-complexity representations.

4. `Throughput target`
If the stage must sustain high throughput with simple timing closure, DSP MACs may be preferable.
If DSP resources are scarce, a shift-add solution may still win.

5. `DSP budget versus LUT/BRAM budget`
MAC/DSP solutions spend DSP slices.
MCM/CSE solutions spend LUTs and routing.
DA spends LUTs and often BRAM or distributed memory.

6. `Routing and fanout`
A theoretically smaller shift-add graph can still lose if routing gets ugly.

7. `Latency and pipeline depth`
Different styles reach different clock rates and need different register insertion strategies.

## Existing Methods

### 1. Cost-model-driven arithmetic synthesis
Examples from MCM and constant-matrix literature use FPGA-aware or adder-aware cost models.
These methods can be exact, heuristic, or ILP-based.
They are good for deciding how to build one fixed arithmetic block.

### 2. Distributed-arithmetic design-space exploration
DA papers already explore LUT partitioning, memory size, throughput, and parallelism.
These methods help choose DA parameters once a stage is already known to be DA-friendly.

### 3. Streaming/dataflow partitioning methods
Framework papers can decide how to partition, pipeline, or schedule a larger graph.
They are better at graph structure than at choosing among MAC vs MCM vs DA for one stage.

## What Seems Missing
What appears less fully solved is a graph-level method that combines:
1. stage identification,
2. arithmetic-style choice,
3. pipeline partitioning,
4. resource and bandwidth constraints,
5. one shared comparison flow.

That gap is why A1 can still be framed as a legitimate project if narrowed carefully.

## Practical Selection Rule
Start with these default rules.

1. Use `MAC` when coefficients are dynamic, high precision is needed, or fast implementation is more important than DSP count.
2. Use `MCM/CSE` when coefficients are fixed, repeated, sparse, or have obvious shared subexpressions.
3. Use `DA` when coefficients are fixed, bit width is modest, and the LUT/BRAM tradeoff beats DSP use.

Then validate those rules by synthesis, not by theory alone.

## Why This Is Not Trivial
The obvious rule can fail.
A shift-add design may save DSPs but lose badly in routing and Fmax.
A DA design may look elegant but consume too much memory.
That is why the project should look for break-even points rather than universal winners.
