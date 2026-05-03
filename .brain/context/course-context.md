# Course Context and Transferable Design Themes

## Midterm Project Summary
The only existing project artifact in the workspace is `Project.pdf`.
It describes a course project on low-pass FIR filter design and implementation.
The brief asks for a 100-tap low-pass filter, fixed-point quantization decisions, and a hardware implementation in Verilog or VHDL.
It explicitly highlights pipelining, reduced-complexity parallel processing for `L=2` and `L=3`, and a combined pipelined plus parallel architecture.
It also asks for hardware implementation results including area, frequency, power, and conclusions.

## What Transfers to the Final Project
This earlier assignment should be treated as context rather than as a template to copy.
The most important transferable design ideas are:
1. Throughput and timing matter as much as functional correctness.
2. Architecture variants should be compared, not merely described.
3. Arithmetic representation and quantization belong in the design story.
4. Hardware claims should be tied to implementation evidence.
5. The writeup should be readable by a future hiring manager.

## What Should Not Transfer Too Literally
The final project should not look like a second FIR filter report with a different filter order.
It should widen the scope from one DSP block to a broader question about hardware/algorithm co-design.
That broader question should still remain within the Parhi-style VLSI DSP world.
The final report should sound like a short technical prospectus, not a submission keyed to a grading rubric.

## Implication for Final Project Framing
The best transition is to move from one fixed FIR architecture to a family of structured linear DSP operators.
That keeps the project grounded in strength reduction, retiming, and parallel processing.
It also creates room for more open-ended exploration, such as comparing exact and strength-reduced arithmetic, or local and task-level pipelining.
This framing preserves course continuity while allowing the final project to feel research-driven and forward-looking.
