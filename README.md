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
CW_EPR_simulation_1_spin_system.m 
Simulation method *CHILI*

CW_EPR_simulation_1_spin_system_simple.m
Simulation method *CHILI*

CW_EPR_simulation_2_spin_system.m
Simulation method *CHILI*

CW_EPR_solid_state_2_spin_system.m
Simulation method *PEPPER*

**Requirements** 

**Input Data** 

**Usage** Download this repository.

**License**

This project is licensed under the MIT License. See the LICENSE file for details.

**Author** Alexey Chubarov https://github.com/chubarov-lab
