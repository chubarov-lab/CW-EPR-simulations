# CW-EPR-simulations
MATLAB scripts for the simulation, visualization, and fitting of CW-EPR spectra using the EasySpin toolbox (https://www.easyspin.org/).
The scripts are intended primarily for simulating nitroxide/nitroxyl radicals in the slow-motion regime using the CHILI module of EasySpin.
https://doi.org/10.5281/zenodo.24937608

**The repository contains scripts for modeling nitroxide/nitroxyl radicals in solution under slow-motion conditions, as well as solid-state or rigid-limit CW-EPR spectra. Both single-component and two-component spin-system models are included.**

**EasySpin Simulation Methods**

*garlic* (isotropic limit, rate of rotational diffusion is very fast) 

https://easyspin.org/easyspin/documentation/userguide_garlic.html

*chili* (slow-motion regime) 

https://easyspin.org/easyspin/documentation/userguide_chili.html

*pepper* (solid-state limit, rotational motion is frozen, the sample is in the rigid limit) 

https://easyspin.org/easyspin/documentation/userguide_pepper.html

**Repository Contents**

**CW_EPR_simulation_1_spin_system.m**

Simulation method *CHILI*, Extended single-component simulation, parameter analysis, and spectral fitting. Includes estimates of central line shift and linewidth, parameter reporting, and data export.

**CW_EPR_simulation_1_spin_system_simple.m**

Simulation method *CHILI*, Simplified single-component simulation and fitting workflow.

**CW_EPR_simulation_2_spin_system.m**

Simulation method *CHILI*, Two-component spin-system simulation and fitting with independently defined rotational correlation times and relative component weights.

**CW_EPR_solid_state_2_spin_system.m**

Simulation method *PEPPER*, Two-component solid-state simulation and fitting. Includes an anisotropic g-tensor with g-strain and a broad spectral component.

**Requirements** 

The following software is required: MATLAB, EasySpin.

The scripts also use standard MATLAB functions for data processing, plotting, and exporting results, including writematrix and exportgraphics.

**Input Data** 

The scripts use experimental EPR spectra acquired with Bruker spectrometers.

The experimental data are loaded using EasySpin.

**Usage** 

Install MATLAB and EasySpin. 

Add the EasySpin installation directory to the MATLAB path. 

Download this repository. 

Put experimental data files into the same folder.

Open the desired MATLAB script.

Update the experimental data path and filename.

**License**

This project is licensed under the MIT License. See the LICENSE file for details.

**Author** Alexey Chubarov https://github.com/chubarov-lab
