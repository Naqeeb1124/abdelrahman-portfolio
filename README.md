# Abdelrahman Mohamed Alnaqeeb: engineering portfolio

**Website:** https://naqeeb1124.github.io/abdelrahman-portfolio/
**Email:** abdelrahmanalnaqeeb@gmail.com
**ORCID:** https://orcid.org/0009-0001-2983-8320

B.Sc. Aerospace Engineering student at Zewail City of Science and Technology (expected June 2027). Research interests: guidance, navigation and control (flight control, multi-agent guidance) and optimization (PDE-constrained and topology optimization, optimal control, CFD).

This repository is the source of the website, a Jekyll site built by GitHub Pages. Each project lives in `_projects/<folder>/`, with an `index.md` page plus its report, code and CAD.

## Projects

### Research and publication

- [When Does Mean-Field Guidance Hold for a Real Fixed-Wing Fleet?](https://naqeeb1124.github.io/abdelrahman-portfolio/projects/31-thesis-mfg-fixed-wing-guidance/): A responder fleet guided by a mean-field-game planner must contain an adaptive swarm before it reaches a protected region. This research asks for which fleet sizes and flight-control limits the planner's density-level prediction stays valid for real fixed-wing aircraft, and which requirement fails first.
- [Flow Splits That Hold at Every Fan Speed](https://naqeeb1124.github.io/abdelrahman-portfolio/projects/32-lotus-power-dryer-topopt/): A dryer's shelves must get the same airflow whether the fans run slow or fast. I proved when a flow split is independent of the operating point, derived certified bounds on how far it drifts, and tested multi-point topology optimisation; on the 20-shelf dryer, plates calibrated with RANS hold every shelf within 2.5% from 0.5 to 5 m/s.
- [Concave Four-Body Relative Equilibria Are Unstable, and Moeckel's Conjecture Holds for Four Bodies](https://naqeeb1124.github.io/abdelrahman-portfolio/projects/31-moeckel-four-body/): Proves the four-body case of Moeckel's conjecture, a problem in celestial mechanics that was open until December 2026: no concave four-body central configuration, for any positive masses, gives a spectrally stable relative equilibrium. The proof is computer assisted, with every inequality verified in rigorous interval and Taylor-model arithmetic.
- [Topology-Optimized Regenerative Cooling Jacket for a 1 kN Rocket Chamber](https://naqeeb1124.github.io/abdelrahman-portfolio/projects/38-regenerative-cooling-jacket/): A regenerative cooling jacket for a 1 kN LOX/RP-1 thrust chamber, with cooling channels laid out by density-based topology optimization and checked in 3D conjugate heat transfer. It is a team project; I run the optimization and simulation.
- [Where Does a Group That Watches Itself Settle?](https://naqeeb1124.github.io/abdelrahman-portfolio/projects/39-site-choice-closed-loop/): Work in progress on mean field games with several equilibria. When some vehicles cannot move, the group can settle at a different site from the one the minimiser of the potential picks out.

### Space traffic and orbital debris

- [Can Satellite Operators Learn to Trust a Coordinator?](https://naqeeb1124.github.io/abdelrahman-portfolio/projects/35-conjunction-coordination/): Game-theoretic study of collision-avoidance coordination between two satellite operators: private, randomized maneuver recommendations cut the coordinator's cost by 31% on paper, but only a targeted safety margin lets operators learn them, after about 13 past events.
- [Noise-Induced Kessler Runaway as a Rare Event](https://naqeeb1124.github.io/abdelrahman-portfolio/projects/36-kessler-rare-events/): Stochastic model of orbital debris growth: the probability of a runaway collision cascade below the deterministic Kessler threshold, estimated with WKB instantons and importance sampling down to probabilities of 10⁻²⁷.

### Guidance, navigation and control

- [Boeing 747 Stability Derivatives and Attitude Autopilots](https://naqeeb1124.github.io/abdelrahman-portfolio/projects/33-b747-flight-control/): Non-dimensional stability derivatives for the Boeing 747 at Mach 0.5 and 20,000 ft, then pitch- and roll-attitude-hold autopilots designed on the linear longitudinal and lateral models.
- [CubeSat ADCS Design](https://naqeeb1124.github.io/abdelrahman-portfolio/projects/15-cubesat-attitude-control/): Attitude control for a 1U CubeSat built entirely through the MATLAB/Simulink API: B-dot detumbling, quaternion PD nadir pointing with reaction wheels, and momentum dumping.
- [Active Suspension Design](https://naqeeb1124.github.io/abdelrahman-portfolio/projects/18-active-suspension-design/): Quarter-car active suspension with pole placement and LQR, tested on step, bump and ISO 8608 road profiles, with a MATLAB animation GUI and a Python port.
- [Robotic Arm Design & Control](https://naqeeb1124.github.io/abdelrahman-portfolio/projects/19-robotic-arm/): 3-DOF servo arm with analytical forward and inverse kinematics and a MATLAB digital twin that drives the Arduino hardware over serial.

### Optimization and CFD

- [Topology Optimization of a Satellite Bracket](https://naqeeb1124.github.io/abdelrahman-portfolio/projects/14-topopt-satellite-bracket/): Compliance minimization of a satellite mounting bracket in SolidWorks Simulation under a 45% mass limit and a stress constraint, converging in 37 iterations.
- [Cold Plate Design with Topology-Optimized Channels](https://naqeeb1124.github.io/abdelrahman-portfolio/projects/08-cold-plate-topopt/): A 350 W additively manufactured copper cold plate: ten fin concepts ranked by a figure of merit, a COMSOL conjugate-heat-transfer check, and adjoint-based topology optimization of the cooling channels.
- [CFD Analysis of NACA0015 Airfoil](https://naqeeb1124.github.io/abdelrahman-portfolio/projects/11-naca0015-cfd-study/): Ansys Fluent study of a NACA 0015 at 35° angle of attack with k-ω SST on a C-grid, compared against Sheldahl and Klimas wind-tunnel data.
- [Joukowsky Airfoil Analysis](https://naqeeb1124.github.io/abdelrahman-portfolio/projects/23-joukowsky-analysis/): Joukowsky airfoils by conformal mapping in MATLAB, with the Kutta condition, pressure and lift curves, and an Ansys Fluent k-ω SST case.
- [Joukowsky Airfoils](https://naqeeb1124.github.io/abdelrahman-portfolio/projects/03-joukowski-airfoil-tool/): Potential-flow theory of Joukowsky airfoils, with a Python tool whose sliders reshape the mapped airfoil and its flow field.

### Propulsion and astrodynamics

- [Jupiter Icy Moons Explorer Investigation](https://naqeeb1124.github.io/abdelrahman-portfolio/projects/10-juice-orbital-analysis/): Reconstruction of ESA JUICE's gravity-assist cruise to Jupiter with SPICE truth data, a Lambert solver and deep-space-maneuver timing optimized by SQP.
- [Ramjet Engine Design](https://naqeeb1124.github.io/abdelrahman-portfolio/projects/21-ramjet-design/): Mach 2.75 ramjet with a two-ramp intake: an exhaustive search over ramp angles gives 6.26 kN net thrust, with off-design unstart and high-Mach checks.
- [Rocket Engine Design](https://naqeeb1124.github.io/abdelrahman-portfolio/projects/22-rocket-engine/): Converging-diverging nozzle at 100 bar and 2200 K (exit Mach 3.68, 4.87 kN), coupled with an adiabatic tank-blowdown model.
- [Turbojet Cycle Design for a Four-Engine Transport](https://naqeeb1124.github.io/abdelrahman-portfolio/projects/37-turbojet-cycle-design/): Ideal-turbojet parametric cycle analysis sized to a transport mission: compressor pressure ratio 15 for minimum cruise TSFC, a 26.9 kg/s engine with a 0.51 m inlet, and a Breguet range of 8,343 km.

### Design and manufacturing

- [Glider Design Project](https://naqeeb1124.github.io/abdelrahman-portfolio/projects/01-glider-design/): Balsa-wood glider sized with OpenVSP estimates of lift, drag and pitching moment, then built and flown: 20 m in testing, 34 m in open air.
- [Two-Stage Gearbox Design](https://naqeeb1124.github.io/abdelrahman-portfolio/projects/07-gearbox-design/): Two-stage gearbox with a total ratio of 20: gear sizing, shaft design with factors of safety from 1.21 to 5.76, and bearing and key selection.
- [Rocket Part CAD + CAM](https://naqeeb1124.github.io/abdelrahman-portfolio/projects/04-rocket-part-cad-cam/): SolidWorks models and Mastercam CNC-turning toolpaths for two mini-rocket parts, with theoretical machining times compared against measured ones.
- [Aquaponics System Design](https://naqeeb1124.github.io/abdelrahman-portfolio/projects/02-aquaponics-design/): Fluid-mechanics sizing of a closed-loop aquaponics system: bell siphon, venturi meter and venturi aerator for a 1,000 L tank at 300 L/h.

### Software and signals

- [Matched Filter Design](https://naqeeb1124.github.io/abdelrahman-portfolio/projects/20-matched-filter-design/): Matched-filter receiver for M-ary PAM: derivation, Monte Carlo symbol error rate for M = 2 to 16, and a vectorized simulation about 70 times faster than Simulink.
- [Web-Based Airfoil Coordinate Generator](https://naqeeb1124.github.io/abdelrahman-portfolio/projects/16-airfoil-coord-generator-xyz/): Flask and React tool that generates NACA 4-digit airfoil coordinates and converts them to the XYZ curve format SolidWorks imports.
- [Shape Hunt Game](https://naqeeb1124.github.io/abdelrahman-portfolio/projects/05-cpp-shape-matching-game/): Object-oriented C++ puzzle game: composite shapes built through inheritance and polymorphism, with levels, lives and scoring.
- [Ambulance Management System](https://naqeeb1124.github.io/abdelrahman-portfolio/projects/06-cpp-hospital-ambulance/): C++ discrete-event simulation of ambulance dispatch across several hospitals, with severity queues, car-type rules and summary statistics.
- [Empower Kids](https://naqeeb1124.github.io/abdelrahman-portfolio/projects/13-child-development-program-website/): Business plan for a children's life-skills workshop program, with its responsive React and Vite website.

## Adding a project

1. Create `_projects/NN-short-name/` with an `index.md`. Front matter:
   - `title`, `description` (the lede on the project page), `summary` (one sentence for the home page);
   - `group` (an id from `_data/groups.yml`) and `order` (position within the group, lower first);
   - optional `context` (course or setting), `period`, `role`, `categories`, `image`, `image_alt`, `image_caption`;
   - `files`, each with `name` and `path`; `math: true` to render `$$...$$` with KaTeX.
2. Large binaries (CAD, `.zip`, simulation results) are stored with Git LFS (see `.gitattributes`). GitHub Pages cannot serve LFS files, so the layout links those extensions through `media.githubusercontent.com`. If you add a new LFS extension, add it to both `.gitattributes` and the `lfs_exts` list in `_layouts/default.html`.
3. To hide a project, move its folder out of `_projects/`; with `published: false` its page disappears but its files are still served.
4. Don't commit virtual environments, `node_modules`, or Simulink caches (`slprj/`, `*.slxc`); `.gitignore` already excludes them.

## Building locally

```powershell
docker run --rm -v "${PWD}:/srv" -v portfolio-bundle:/usr/local/bundle -w /srv ruby:3.3 bash -c "bundle install && bundle exec jekyll build --baseurl /abdelrahman-portfolio"
```

## License
MIT. Feel free to reuse code with attribution.
