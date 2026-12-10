Created By: Thomas Garcia  
Institution: Villanova University  
Academic Level: Undergraduate  
Program at Time of Completion: Mechanical Engineering  
Course: ME 3950  
Project: Computational Heat Conduction & Mesh Generation  
Date: Fall 2022  

---

# Computational Heat Conduction & Mesh Generation

A MATLAB-based numerical simulation developed to solve the two-dimensional steady-state heat conduction equation using finite difference methods. The project investigates how computational mesh generation and grid resolution influence the accuracy of numerical solutions.

The program constructs a computational mesh over a two-dimensional unit square, applies specified thermal boundary conditions, and iteratively solves the governing Laplace equation until a convergence criterion is satisfied.

The numerical solution is compared against an analytical solution to evaluate the behavior of the computational model and understand the relationship between mesh resolution and numerical accuracy.

---

### Key Concepts & Implementation

- **Computational Mesh Generation:** Constructs a two-dimensional computational grid across a unit square domain using independently configurable x and y mesh dimensions.
- **Finite Difference Method (FDM):** Approximates the governing partial differential equation using neighboring grid points.
- **Steady-State Heat Conduction:** Solves the two-dimensional Laplace equation to determine the temperature distribution throughout the domain.
- **Boundary Condition Implementation:** Defines thermal boundary conditions along all four edges of the computational domain.
- **Iterative Numerical Solver:** Uses an iterative finite difference approach to update interior temperature values until convergence.
- **Residual-Based Convergence:** Calculates the accumulated absolute change between successive iterations to determine whether the solution has reached steady state.
- **Analytical Solution Comparison:** Constructs an analytical temperature distribution to provide a reference for evaluating the numerical solution.
- **Numerical Visualization:** Generates two-dimensional temperature distribution plots using MATLAB's image visualization capabilities.
- **Heat Flux Calculations:** Computes approximate temperature gradients in the x and y directions after convergence.
- **Grid Resolution Analysis:** Provides configurable mesh dimensions to investigate how computational discretization influences numerical results.

---

# Technologies

- MATLAB
- Numerical Methods
- Finite Difference Method (FDM)
- Computational Mesh Generation
- Iterative Numerical Solvers
- Partial Differential Equations (PDEs)
- Numerical Convergence Analysis
- Scientific Computing
- Data Visualization

---

### Mathematical Foundations

The project considers a two-dimensional steady-state heat conduction problem over a unit square domain.

The governing partial differential equation is the two-dimensional Laplace equation:

\[
\frac{\partial^2 T}{\partial x^2}
+
\frac{\partial^2 T}{\partial y^2}=0
\]

Where:

- \(T\) represents temperature.
- \(x\) represents the horizontal spatial coordinate.
- \(y\) represents the vertical spatial coordinate.

**Boundary Conditions**

The problem specifies the following thermal boundary conditions:

| Boundary | Condition |
|---|---|
| Left (\(x=0\)) | \(T=0\) |
| Right (\(x=1\)) | \(T=0\) |
| Bottom (\(y=0\)) | \(\frac{\partial T}{\partial y}=0\) |
| Top (\(y=1\)) | \(T=\sin(\pi x)\) |

The bottom boundary represents an insulated surface with zero temperature gradient in the vertical direction.

**Analytical Solution**

The analytical solution provided by the assignment is:

\[
T(x,y)=
\frac{\sin(\pi x)\cosh(\pi y)}
{\cosh(\pi)}
\]

This expression provides a reference temperature distribution that can be used to evaluate the numerical approximation.

---

### Computational Mesh Generation

The computational domain is defined as a unit square with a length and width of 1 meter.

The mesh is independently configurable in both spatial directions.

The grid spacing is calculated using:

\[
\Delta x=\frac{L}{m_x}
\]

\[
\Delta y=\frac{W}{n_y}
\]

Where:

- \(L\) represents the domain length.
- \(W\) represents the domain width.
- \(m_x\) represents the number of horizontal mesh divisions.
- \(n_y\) represents the number of vertical mesh divisions.
- \(\Delta x\) and \(\Delta y\) represent the corresponding grid spacing.

The assignment specifies three computational mesh configurations:

| Configuration | Horizontal Spacing | Vertical Spacing |
|---|---:|---:|
| Mesh 1 | 0.10 | 0.10 |
| Mesh 2 | 0.05 | 0.05 |
| Mesh 3 | 0.10 | 0.05 |

The purpose of these configurations is to investigate the effects of both uniform and nonuniform mesh discretization on the numerical solution.

The MATLAB implementation constructs the spatial coordinate arrays independently and initializes the temperature matrix across the computational domain.

---

### Numerical Methodology

The numerical solution is obtained by approximating the Laplace equation using a finite difference formulation.

For an equally spaced computational grid, the interior temperature is updated using the neighboring grid points:

\[
T_{i,j}=
\frac{
T_{i+1,j}+
T_{i-1,j}+
T_{i,j+1}+
T_{i,j-1}
}{4}
\]

This formulation calculates the temperature at an interior grid point using the average of its four adjacent neighbors.

The implementation updates the temperature matrix iteratively using an in-place, Gauss-Seidel-style approach.

**Iteration & Convergence**

The program initializes the interior temperature values and repeatedly updates the computational grid.

During each iteration:

1. The previous temperature matrix is preserved.
2. Interior grid temperatures are recalculated using neighboring values.
3. The accumulated absolute difference between successive temperature matrices is calculated.
4. The residual is compared against the specified convergence threshold.
5. Iterations continue until convergence or the maximum iteration limit is reached.

The residual is calculated as:

\[
R=
\sum_{i,j}
\left|
T_{i,j}^{(k)}-T_{i,j}^{(k-1)}
\right|
\]

The convergence condition is:

\[
R<\epsilon
\]

Where \(\epsilon\) represents the specified convergence criterion.

The current MATLAB implementation uses:

- Maximum Iterations: 100,000
- Convergence Criterion: 0.0001
- Initial Interior Temperature: 0

---

### Numerical Visualization & Analytical Comparison

The program generates two separate temperature distribution visualizations.

**1. Numerical Steady-State Temperature Distribution**

The numerical solution is displayed using MATLAB's `imagesc()` function.

The visualization includes:

- Two-dimensional temperature distribution.
- Spatial coordinate axes.
- Equal axis scaling.
- Temperature color mapping.
- Colorbar representing temperature values.


**2. Analytical Steady-State Temperature Distribution**

The analytical temperature distribution is independently calculated using the provided closed-form solution.

A separate visualization is generated to display the analytical temperature field across the unit square.

This provides a reference for examining the numerical temperature distribution against the theoretical solution.

---
### Screenshots  
Numerical Solution  
![alt text](image.png)  

Analytical Solution  
![alt text](image-1.png)  

Parameters and iterations to produce analytical solution  
![alt text](image-2.png)  


---

### Heat Flux Calculations

Following convergence, the implementation calculates approximate temperature gradients throughout the interior computational domain.

The directional calculations are:

\[
q_x=-\frac{\partial T}{\partial x}
\]

\[
q_y=-\frac{\partial T}{\partial y}
\]

The MATLAB implementation approximates these gradients using finite differences:

\[
q_x\approx-
\frac{T_{i+1,j}-T_{i,j}}{\Delta x}
\]

\[
q_y\approx-
\frac{T_{i,j+1}-T_{i,j}}{\Delta y}
\]

These calculations provide additional information about the spatial temperature gradients throughout the computational domain.

The implementation initializes boundary gradient values separately from interior calculations.

---

### Results & Numerical Validation

The project focuses on evaluating the relationship between computational mesh resolution and the resulting numerical temperature distribution.

The analytical solution provides a theoretical reference for examining numerical behavior.

The three specified mesh configurations allow investigation of:

- Effects of increasing computational grid resolution.
- Differences between uniform and nonuniform mesh spacing.
- Influence of spatial discretization on numerical approximations.
- Iterative convergence behavior.
- Differences between numerical and analytical temperature distributions.

The MATLAB implementation also reports the following computational information:

- Mesh dimensions.
- Horizontal and vertical grid spacing.
- Final residual.
- Convergence criterion.
- Number of iterations required to reach the convergence condition.

---

### Development & Technical Considerations

This project involved implementing a numerical solver from the mathematical formulation rather than relying on an existing heat transfer simulation package.

The primary technical considerations included:

- Translating a partial differential equation into a finite difference formulation.
- Constructing and indexing a two-dimensional computational mesh.
- Applying boundary conditions to the temperature matrix.
- Implementing iterative numerical updates.
- Determining an appropriate convergence criterion.
- Comparing numerical approximations against an analytical solution.
- Visualizing computational results using MATLAB.

The project demonstrates the application of numerical methods and computational discretization to a physical engineering problem.

---

### Project Deliverables

The project consists of two primary components:

**MATLAB Implementation (`MeshGeneration.m`)**

The computational implementation responsible for generating the mesh, initializing boundary conditions, iteratively solving the governing equation, calculating temperature gradients, and generating numerical and analytical visualizations.

**Project Assignment & Mathematical Specification (PDF)**

The original ME 3950 computational project specification, including the governing heat conduction equation, boundary conditions, required mesh configurations, and analytical reference solution.

---

### Conclusion

This project applies computational mesh generation and finite difference methods to a two-dimensional steady-state heat conduction problem.

By implementing an iterative numerical solver and constructing an analytical reference solution, the project establishes a framework for investigating numerical approximations and the influence of spatial discretization.

The implementation demonstrates practical applications of MATLAB, numerical analysis, partial differential equations, computational modeling, and scientific visualization in engineering problem-solving.
