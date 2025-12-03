# CIS I - Programming Assignment 4 (Matlab)
Luiza Brunelli and Pranhav Sundararajan

# Project Organization
The `CIS_2025_PA4_MATLAB` folder contains four directories: `programs`, `2025_pa345_student_data`, `output`, and validation/analysis scripts are located in the `programs` directory. 

For the main `pa4_run.m` script, the `2025_pa345_student_data` directory must contain all of the input text files and must be at the same level as `programs`. 

Inside the `programs` directory and inside `helper_functions` is where all the code files are located and used by the main script `pa4_run.m` and the main function `pa4.m`. 

For proper use, one has to simply download the zip file for this repository or clone it, enter into `CIS_2025_PA4_MATLAB/programs` and run the `pa4_run.m` script. 

This will create an `output` directory inside `CIS_2025_PA4_MATLAB` in which the resulting output file will be placed. 
Upon downloading this repository, the output folder will already contain output files for each dataset. 
These files are produced from our code inside this repository. These files will be overwritten when the `pa4_run.m` script is run again.

## Files
* **`pa4_run.m`** - Main script that when run calls `pa4.m`. This script allows the user to set the parameters for `pa4.m`, choosing whether the input is a 'Debug' or 'Unknown' file and what file letter to use.
* **`pa4.m`** - Main function for PA4. It implements the **Iterative Closest Point (ICP)** algorithm. It reads input data, computes initial kinematic frames ($F_A$, $F_B$, $\vec{d}_k$), and iteratively refines the registration transformation ($F_{reg}$) by alternating between finding closest points on the mesh and registering the point clouds.
* **`find_transformation.m`** - Calculates the rigid transformation (rotation and translation) between two sets of 3D points using SVD (Arun's method).
* **`invert_transform.m`** - Inverts a rigid body transformation (R, t) to its inverse (R', -R'*t).
* **`closest_point_on_triangle.m`** - Finds the closest point on a single 3D triangle to a query point using barycentric coordinates and Voronoi regions.
* **`closest_point_on_mesh.m`** - Finds the globally closest point on a surface mesh by performing a linear search over all triangles.
* **`read_body.m`** - Reads a 'ProblemX-BodyY.txt' file to extract the N marker coordinates and the tip coordinate.
* **`read_mesh.m`** - Reads a 'ProblemXMesh.sur' file to extract the vertex list and triangle index list.
* **`read_sample_readings.m`** - Reads a '...-SampleReadingsTest.txt' file to extract all A-body and B-body marker readings for all sample frames.
* **`write_output.m`** - Writes the final transformed sample points ($\vec{s}_k$), closest mesh points ($\vec{c}_k$), and residual errors to the specified 'PA4-X-Output.txt' file format.
* **`run_validation_tests.m`** - Performs unit tests on core math functions (`find_transformation`, `closest_point_on_triangle`) and includes a System-Level Synthetic ICP Test to verify the iterative convergence logic.
* **`analyze_pa4_results.m`** - Runs the program on all provided datasets (Debug and Unknown) and tabulates the error metrics (RMSE) against the provided ground truth answer files.