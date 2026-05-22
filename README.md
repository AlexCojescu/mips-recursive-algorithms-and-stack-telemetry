# MIPS Architecture: Deep Tree Recursion, Context Preservation & Stack Frameworks

This module explores nested tree-recursion patterns, recursive state preservation constraints, and runtime memory architectures in MIPS32 assembly. The codebase isolates the structural transitions from flat iterative pipelines into cascading, multi-branch call networks, explicitly illustrating how complex structural state bounds are managed within low-level hardware constraints.

## 📂 Repository Architecture

The project features a series of highly structured C blueprints, recursive assembly algorithms, and a trace journal mapping memory contexts:

### 1. Refactored Dynamic Sequencer (`fib.s`)
[cite_start]A refined iteration of an integer sequencing tool updated for dynamic execution rules[cite: 1820, 1821].
* [cite_start]**Decoupled Data Frames:** Fully strips away locked, static memory buffer declarations (`.word 13`) from the static segment[cite: 1828, 1830].
* [cite_start]**Interactive Evaluation:** Integrates standard execution system calls (`syscall 5`) to stream arbitrary user values into register thresholds (`$t3`), transforming an absolute calculation loop into a versatile CLI program[cite: 1822].

### 2. Dual-Branch Structural Tree Recursion (`recursion.c` / `recursion.s`)
[cite_start]A robust implementation of complex algorithmic branching using a cascading call design[cite: 1857].
* **Mathematical Blueprint:** Computes an additive sequence with complex branching characteristics:
  $$\text{recursion}(m) = \text{recursion}(m - 2) + \text{recursion}(m - 1)$$
* **Context Overwrite Protections:** Manages data channels carefully to protect original values from being corrupted by sub-calls. [cite_start]The function dynamically caches arguments (`$a0`) and primary call outputs (`$v0`) sequentially within the active call frame before invoking the second operational phase[cite: 1860, 1864].

### 3. Multi-Offset Splitting Induction (`recursion1.c` / `recursion1.s`)
An advanced algebraic pipeline evaluating multiple base cases and asymmetric offsets.
* **Complex Multi-Condition Splits:** Translates multi-tiered conditional statements ($m == -1$, $m == -2$, $m < -2$) using efficient MIPS comparison rules (`slti` and `beq`).
* **Asymmetric Call Steps:** Executes unbalanced mathematical operations across shifting integer boundaries to evaluate variable-step patterns:
  $$\text{recursion}(m) = \text{recursion}(m - 3) + m + \text{recursion}(m - 2)$$

---

## 🔬 Recursive Execution & Stack Mechanics

### 1. The Necessity of Parameter Accumulation
[cite_start]In non-leaf procedures, downstream invocations inherently clobber the shared argument register (`$a0`) and return register (`$v0`)[cite: 1860, 1864]. [cite_start]To prevent mathematical state data from being destroyed, variables must be explicitly saved onto the system stack[cite: 1860, 1864].


### 2. Stack Frame Anatomy (12-Byte vs. 16-Byte Layouts)
Each recursive step dynamically constructs an activation record to manage local variables independently across the runtime execution tree:

#### [cite_start]Standard 12-Byte Matrix (`recursion.s`) [cite: 1852]
* Designed to track one historic argument copy and one intermediate evaluation return:
