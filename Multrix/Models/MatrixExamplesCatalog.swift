//
//  MatrixExamplesCatalog.swift
//  Multrix
//

import SwiftUI

enum MatrixDomain: String, CaseIterable, Identifiable, Sendable {
    case science
    case engineering
    case math
    case computing

    var id: String { rawValue }

    var title: String {
        switch self {
        case .science: "Science"
        case .engineering: "Engineering"
        case .math: "Math"
        case .computing: "Computing"
        }
    }

    var systemImage: String {
        switch self {
        case .science: "atom"
        case .engineering: "gearshape.2.fill"
        case .math: "function"
        case .computing: "cpu.fill"
        }
    }

    var color: Color {
        switch self {
        case .science: .teal
        case .engineering: .orange
        case .math: .purple
        case .computing: .blue
        }
    }
}

struct MatrixExampleLoadRequest: Equatable, Sendable {
    let id = UUID()
    let example: MatrixUseExample
}

struct MatrixUseExample: Identifiable, Hashable, Sendable {
    let number: Int
    let domain: MatrixDomain
    let title: String
    let subfield: String
    let matrixShape: String
    let summary: String
    let eli5: String
    let rowsMeaning: String
    let colsMeaning: String
    let operationNote: String
    let concreteExample: MatrixConcreteExample

    var id: Int { number }

    var exampleMatrix: [[Int]] { concreteExample.matrixA }
    var partnerMatrix: [[Int]] { concreteExample.matrixB }
    var exampleNote: String { concreteExample.note }
}

enum MatrixExamplesCatalog {
    static let all: [MatrixUseExample] = {
        let raw: [(MatrixDomain, String, String, String, String, String, String, String, String)] = [
            // MARK: - Science (1–25)
            (.science, "Quantum State Gates", "Quantum Physics", "2×2",
             "Unitary matrices rotate and entangle qubit probability amplitudes without losing total probability.",
             "Imagine a magic coin that can be partly heads and partly tails at the same time. A 2×2 matrix is like a special flip rule that mixes those two chances together without ever making the coin disappear. Every time a quantum computer runs a step, it multiplies the coin's chances by a new flip-rule grid.",
             "Output basis states |0⟩, |1⟩", "Input basis states |0⟩, |1⟩",
             "H · |0⟩ puts a qubit into an equal superposition"),

            (.science, "Pauli Spin Matrices", "Quantum Mechanics", "2×2",
             "Three complex 2×2 matrices model electron spin measurements along the x, y, and z axes.",
             "Picture a tiny invisible spinning top inside every electron that can only spin up or down when you peek at it. Scientists keep three tiny 2×2 number grids—one for peeking left-right, one for front-back, and one for up-down—to predict which way the top will point when you check.",
             "Spin-up / spin-down outputs", "Spin-up / spin-down inputs",
             "Eigenvalues ±1 predict every possible spin measurement"),

            (.science, "Lorentz Spacetime Boosts", "Special Relativity", "4×4",
             "Transform time and 3D space coordinates between observers moving near the speed of light.",
             "If your friend zooms past you in a super-fast rocket, their watch ticks a little slower and their ruler looks a little shorter to you. A 4×4 matrix is the exact recipe that converts where and when something happened on Earth into where and when your friend sees it from the rocket.",
             "Transformed (ct', x', y', z')", "Original (ct, x, y, z)",
             "Preserves the spacetime interval c²t² − x² − y² − z²"),

            (.science, "Ray-Transfer Optics (ABCD)", "Optics", "2×2",
             "Track a light ray's height and angle through lenses, mirrors, and air gaps by multiplying 2×2 blocks.",
             "Imagine shining a tiny laser pointer through a row of magnifying glasses and mirrors. Each lens has a tiny 2×2 scorecard saying how much it bends the beam, and multiplying those scorecards together tells you exactly where the laser dot lands at the very end.",
             "Exit height & ray angle", "Entry height & ray angle",
             "M_total = M_lens2 · M_space · M_lens1 models a full telescope"),

            (.science, "Leslie Population Projections", "Ecology", "k×k",
             "Forecast wildlife population sizes across age brackets using birth rates in row 1 and survival rates below.",
             "Suppose you count baby rabbits, grown-up rabbits, and grandpa rabbits in a meadow. The top row of the grid says how many babies each age group has, and the other rows say how many grow up to the next age—multiply once to see next year's bunnies!",
             "Next-year age groups", "Current-year age groups",
             "P(t+1) = L · P(t) reveals whether a species will grow or decline"),

            (.science, "Stoichiometric Reaction Balancing", "Chemistry", "e×r",
             "Encode how many atoms of each element appear in reactants and products to balance chemical equations.",
             "Baking a chemical reaction is like building LEGO models where you cannot lose or invent a single brick. The grid counts how many red, blue, and white atom-bricks sit in each molecule so you can find the exact recipe with zero leftover pieces.",
             "Chemical elements (C, H, O…)", "Molecules in the reaction",
             "Null space of S · x = 0 gives exact whole-number coefficients"),

            (.science, "DNA Substitution Models", "Genetics", "4×4",
             "Model probabilities of nucleotide bases A, C, G, and T mutating into one another over evolutionary time.",
             "DNA is a giant storybook written with just four letters: A, C, G, and T, and over millions of years a few typos creep in. A 4×4 grid lists the chance of each letter accidentally turning into any other letter, helping biologists figure out how long ago two animals shared a great-grandparent.",
             "Current base (A, C, G, T)", "Mutated base (A, C, G, T)",
             "P(t) = exp(Q · t) estimates evolutionary distance between species"),

            (.science, "Gene Expression Profiles", "Bioinformatics", "g×s",
             "Store activation levels of thousands of genes across patient tissue samples to find disease biomarkers.",
             "Every cell in your body has thousands of tiny dimmer switches called genes—some turned up bright, others turned way down. Doctors put all those brightness numbers into a huge spreadsheet grid so computers can spot which switches look different in sick cells versus healthy ones.",
             "Individual genes", "Biological samples or cells",
             "SVD & clustering uncover hidden cell types and tumor subtypes"),

            (.science, "Epidemic Contact Mixing", "Epidemiology", "a×a",
             "Capture average daily contacts between age groups to project how fast an infection spreads.",
             "Kids mostly high-five other kids at school, while parents mostly talk to other grown-ups and their own kids. A contact grid writes down how often each age group bumps into every other age group so health teams can predict how fast a cold will spread.",
             "Susceptible age bracket", "Infectious age bracket",
             "Largest eigenvalue of the next-generation matrix gives R₀"),

            (.science, "Molecular Inertia Tensor", "Physical Chemistry", "3×3",
             "Summarize how a molecule's mass is distributed in 3D to predict rotational spectra.",
             "Try spinning a pencil like a helicopter blade versus rolling it between your palms—one way is much easier to spin! A 3×3 grid records how hard a tiny molecule is to tumble in every direction so chemists can recognize it by the light it absorbs.",
             "x, y, z torque components", "x, y, z angular velocity",
             "Diagonalizing I finds principal rotation axes for spectroscopy"),

            (.science, "Seismic Wave Propagation", "Geophysics", "6×6",
             "Relate rock stress and elastic stiffness in anisotropic crust layers to model earthquake waves.",
             "Underground rock is layered like a giant stack of crackers and jelly—pushing straight down feels different from pushing sideways. A 6×6 stiffness grid tells geologists how bouncy or stiff the rock is in every direction so they can predict how fast earthquake wiggles will arrive.",
             "Stress tensor components", "Strain tensor components",
             "σ = C · ε predicts P-wave and S-wave speeds underground"),

            (.science, "Atmospheric Radiative Transfer", "Climate Science", "L×L",
             "Track how sunlight and infrared heat scatter and absorb between stacked atmospheric layers.",
             "Imagine the sky as a tall stack of blankets wrapping around Earth, where warmth bounces up and down between layers. A matrix records how much heat each blanket passes to the blankets above and below it, helping scientists forecast how warm the ground gets.",
             "Destination altitude layer", "Source altitude layer",
             "Coupled layer matrices estimate surface warming under CO₂ shifts"),

            (.science, "Ocean Circulation Transport", "Oceanography", "N×N",
             "Represent water and heat fluxes exchanged across global ocean grid boxes.",
             "Picture dividing the whole ocean into giant swimming-pool boxes with pumps moving warm and cold water between neighbors. The matrix is the giant pump chart saying how many buckets each box sends to the next, letting scientists simulate centuries of ocean currents.",
             "Receiving ocean grid cell", "Origin ocean grid cell",
             "Sparse matrix steps simulate centuries of carbon uptake"),

            (.science, "Neural Connectivity (Connectomes)", "Neuroscience", "n×n",
             "Map synaptic weights or functional correlations between every pair of brain regions.",
             "Your brain is like a busy city where neighborhoods constantly send text messages to each other. A big square grid lists how loud and fast every neighborhood talks to every other neighborhood so scientists can spot the brain's main highways.",
             "Target brain region", "Source brain region",
             "Graph spectra identify hubs and communication pathways"),

            (.science, "Crystallographic Symmetry Operations", "Materials Science", "3×3",
             "Describe rotations, reflections, and inversions that map a crystal lattice onto itself.",
             "Turn a snowflake by one-sixth of a circle and it looks completely unchanged! A 3×3 matrix describes every twist or mirror flip that leaves a crystal's neat rows of atoms looking identical, helping scientists sort every gem and mineral on Earth.",
             "Transformed lattice axes", "Original lattice axes",
             "Classifies all 230 3D crystal space groups"),

            (.science, "Protein Distance Maps", "Structural Biology", "r×r",
             "Record pairwise distances between every pair of amino acids to visualize 3D protein folds.",
             "A protein starts like a long beaded necklace that folds itself into a crumpled 3D origami sculpture. The matrix is a big chart measuring how far apart every bead is from every other bead, which is enough clues to rebuild the exact 3D origami shape!",
             "Amino acid residue i", "Amino acid residue j",
             "AlphaFold predicts distance matrices to reconstruct 3D shapes"),

            (.science, "Radioactive Decay Chains", "Nuclear Physics", "m×m",
             "Track isotopes decaying into daughter nuclei at coupled exponential rates over time.",
             "Some heavy atoms pop like popcorn and turn into new kinds of atoms, which then pop again into even newer ones. A matrix tracks how fast each pile shrinks and fills the next pile so physicists know exactly what is left after a thousand years.",
             "Isotope abundance at t+dt", "Parent isotope abundances",
             "dN/dt = A · N solves multi-step uranium and thorium series"),

            (.science, "Food-Web Interaction Strengths", "Marine Biology", "s×s",
             "Quantify how each predator and prey species affects every other species' growth rate.",
             "In a coral reef, more sharks means fewer medium fish, which actually lets tiny fish grow in number! A grid writes a plus or minus score for how each creature helps or hurts every other creature so biologists can see if the reef stays in balance.",
             "Affected species", "Influencing species",
             "Jacobian eigenvalues test whether an ecosystem is stable"),

            (.science, "Astronomical Sky Coordinate Transforms", "Astronomy", "3×3",
             "Convert star positions between equatorial, ecliptic, galactic, and telescope mount frames.",
             "A star map on paper is flat, while Earth spins and tilts like a wobbling top under the night sky. Multiplying a star's position by a 3×3 rotation grid tells a giant observatory telescope the exact left-right and up-down tilt needed to keep that star centered.",
             "Target sky frame axes", "Source sky frame axes",
             "Guides observatory domes to track faint galaxies across the sky"),

            (.science, "Metabolic Flux Balance Analysis", "Systems Biology", "m×r",
             "Relate intracellular metabolites to enzymatic reactions to predict microbial growth.",
             "Inside a single bacterium is a miniature factory turning sugar into energy and building blocks along hundreds of assembly lines. The grid tracks which ingredients go into and come out of every assembly line so scientists can see what the tiny cell can make without running out of parts.",
             "Metabolites", "Biochemical reactions",
             "S · v = 0 enforces steady-state mass conservation inside a cell"),

            (.science, "Polarized Light Jones Calculus", "Photonics", "2×2",
             "Model horizontal and vertical electric field components passing through waveplates and polarizers.",
             "Light waves wiggle up-and-down or side-to-side like shaking a jump rope, and sunglasses act like picket fences that only let one direction slip through. Each lens or filter is a tiny 2×2 grid that tells you how much wiggle survives on the other side.",
             "Output Ex, Ey amplitudes", "Input Ex, Ey amplitudes",
             "J_out = J_filter · J_in predicts LCD and laser beam intensity"),

            (.science, "Normal Modes of Molecular Vibration", "Spectroscopy", "3N×3N",
             "Mass-weighted Hessian matrices reveal the exact frequencies at which chemical bonds stretch and bend.",
             "Imagine atoms as bouncy balls connected by tiny springs, all jiggling together like a musical instrument. A matrix of all those spring strengths tells chemists the exact secret notes each molecule hums when light shines on it.",
             "Atomic force coordinates", "Atomic displacements",
             "Eigenvalues match peaks seen in infrared spectroscopy"),

            (.science, "Pharmacokinetic Compartment Models", "Pharmacology", "c×c",
             "Model drug transfer rates between blood plasma, organs, and elimination pathways.",
             "When you swallow medicine, it moves from your tummy into your blood, then into your muscles, and slowly leaves your body like water flowing through connected buckets. A matrix tracks the drip speed between every pair of buckets so doctors pick a safe, helpful dose.",
             "Destination body compartment", "Source body compartment",
             "Predicts safe dosing schedules and peak blood concentrations"),

            (.science, "Gravitational Lensing Magnification", "Astrophysics", "2×2",
             "Jacobian distortion matrices map how massive galaxy clusters stretch background starlight into arcs.",
             "A super-heavy cluster of galaxies bends passing starlight just like looking through the curved bottom of a glass bottle. A 2×2 stretch grid tells astronomers how much the sky got magnified and warped so they can un-squish the picture of distant galaxies.",
             "Source sky angle", "Observed image angle",
             "1 / det(A) gives the brightness boost of a lensed galaxy"),

            (.science, "Magnetic Resonance Spin Echoes", "Medical Physics", "3×3",
             "Rotation matrices evolve nuclear magnetization vectors under MRI radio-frequency pulses.",
             "An MRI machine acts like a giant magnet that lines up tiny compass needles inside water droplets in your body, then nudges them sideways with gentle radio waves. Multiplying by 3×3 spin grids lets doctors choreograph those nudges to take super-clear pictures inside you without any X-rays.",
             "Rotated Mx, My, Mz", "Initial Mx, My, Mz",
             "Designs sharp contrast sequences for brain and tissue scans"),

            // MARK: - Engineering (26–50)
            (.engineering, "Finite Element Stiffness Analysis", "Structural Engineering", "N×N",
             "Assemble beam and shell stiffness matrices to compute deflections and stress across bridges and buildings.",
             "To test a bridge before building it, engineers slice it into thousands of tiny triangles in a computer, like a giant toothpick sculpture. A huge stiffness grid records how much each corner bends when a heavy truck drives across, proving the bridge will stay strong.",
             "Nodal forces", "Nodal displacements",
             "K · u = f verifies structures withstand wind and earthquakes"),

            (.engineering, "Robot Arm Forward Kinematics", "Robotics", "4×4",
             "Chain Denavit–Hartenberg matrices for every joint to compute the exact pose of a robot's gripper.",
             "Think of your shoulder, elbow, and wrist: bending any one joint moves your fingertips to a new spot in the room. Each robot joint gets a 4×4 move-and-turn grid, and multiplying them in order tells the robot's brain the exact spot its hand will reach.",
             "World frame (x, y, z, 1)", "End-effector frame",
             "T_total = T₁ · T₂ · … · T₆ locates a 6-axis industrial arm"),

            (.engineering, "State-Space Control Systems", "Control Engineering", "n×n",
             "Represent aircraft, rockets, and cruise control dynamics in compact matrix differential equations.",
             "Balancing a broomstick upright on your palm means watching how fast it leans and nudging your hand just right. Control engineers pack position, speed, and motor nudges into matrices so rockets and cruise control stay perfectly steady automatically.",
             "Next state derivatives", "Current state & control inputs",
             "ẋ = A·x + B·u designs stable autopilots and feedback loops"),

            (.engineering, "Kalman Filter Sensor Fusion", "Aerospace & Autonomy", "n×n",
             "Blend noisy GPS, IMU, and wheel-encoder readings using covariance and gain matrices in real time.",
             "Imagine walking blindfolded while one friend guesses your steps and another peeks at a blurry map—neither is perfect alone, but blending their best guesses is super accurate! Kalman matrices weigh how trustworthy each sensor is every split second so rockets and cars never get lost.",
             "Estimated state variables", "Sensor measurements",
             "Guided Apollo to the Moon and powers modern self-driving cars"),

            (.engineering, "Kirchhoff Circuit Nodal Analysis", "Electrical Engineering", "n×n",
             "Collect resistor conductances into a matrix to solve voltages at every node of a complex circuit.",
             "Electricity flowing through wires is a lot like water racing through a maze of skinny and wide garden hoses. Putting all the hose connections into a matrix lets engineers solve the exact water pressure at every single corner in one clean step.",
             "Circuit node equations", "Unknown node voltages",
             "G · v = i powers SPICE circuit simulators"),

            (.engineering, "MIMO Wireless Channel Matrices", "Telecommunications", "r×t",
             "Model radio signal amplitude and phase between every transmit and receive antenna in 5G and Wi-Fi.",
             "Your Wi-Fi router has several antennas shouting at once, and those radio waves bounce off walls and mix together in midair like overlapping voices in a hallway. Your phone measures a channel grid of who bounced where, then uses matrix math to untangle every voice cleanly!",
             "Receive antennas", "Transmit antennas",
             "y = H · x + n enables spatial multiplexing for gigabit speeds"),

            (.engineering, "Two-Port S-Parameter Networks", "RF Engineering", "2×2",
             "Describe reflected and transmitted microwave waves across amplifiers, filters, and antennas.",
             "When a fast radio wave hits a tiny microchip, part of it passes straight through and part bounces back like an echo off a wall. A 2×2 grid measures what gets through and what echoes back so engineers make sure your phone signal doesn't bounce away.",
             "Reflected/exiting wave ports", "Incident wave ports",
             "S-matrix sweeps prevent signal loss in high-frequency boards"),

            (.engineering, "Heat Conduction Grid Solvers", "Thermal Engineering", "N×N",
             "Discretize temperature across chip heatsinks or turbine blades to locate dangerous hotspots.",
             "Put one end of a metal spoon in hot soup and warmth creeps steadily toward the handle, spot by spot. Engineers divide a computer chip into tiny squares and use a matrix to track heat sharing between neighbors so nothing ever overheats.",
             "Heat balance at mesh nodes", "Node temperatures",
             "A · T = q predicts steady-state and transient cooling"),

            (.engineering, "Power Grid Load Flow (Y-Bus)", "Power Systems", "b×b",
             "Admittance matrices connect substations and transmission lines to balance megawatts across cities.",
             "A city's power grid is a giant web of power plants, cables, and neighborhoods all sharing electricity at the exact same moment. A giant connection matrix tells operators how much power flows down every wire so everyone's lights stay on even on the hottest summer day.",
             "Grid buses (current)", "Grid buses (voltage)",
             "I = Y_bus · V prevents cascading blackouts during peak load"),

            (.engineering, "Origin–Destination Traffic Demand", "Civil Engineering", "z×z",
             "Count daily trips between city zones to size highways, bus routes, and rail lines.",
             "Every morning, thousands of people drive from home neighborhoods to work or school neighborhoods. City planners fill a big grid with 'from here' on the rows and 'to there' on the columns so they know exactly where to add buses, bike lanes, or bridges.",
             "Origin neighborhood", "Destination neighborhood",
             "Guides intersection timing and transit expansion budgets"),

            (.engineering, "Aircraft Stability Derivatives", "Aeronautical Engineering", "6×6",
             "Capture how pitch, roll, yaw, and airspeed couple together when wind gusts hit a wing.",
             "When a gust of wind tips a paper airplane's left wing up, it also starts turning and dipping its nose at the same time. A 6×6 grid tracks how every wiggle nudges every other wiggle so real airplanes fly smoothly and straighten themselves out.",
             "Aerodynamic forces & moments", "Flight state perturbations",
             "Ensures planes naturally damp out Dutch roll and turbulence"),

            (.engineering, "Modal Vibration Analysis", "Mechanical Engineering", "n×n",
             "Solve generalized eigenvalue problems of mass and stiffness matrices to avoid resonant failure.",
             "Push someone on a swing at just the right rhythm and they go higher and higher—that's resonance, and you definitely don't want a bridge or airplane wing swinging like that! Mass and stiffness matrices find those exact bouncy rhythms ahead of time so engineers can avoid them.",
             "Degrees of freedom", "Mode shape amplitudes",
             "K · φ = ω² · M · φ keeps wings and engines from shaking apart"),

            (.engineering, "Acoustic Room Impulse Mixing", "Audio Engineering", "m×m",
             "Feedback delay network matrices scatter echoes smoothly to synthesize natural concert hall reverb.",
             "Clap your hands inside a big marble hall and the sound bounces off walls, ceiling, and floor in a smooth shimmering cloud. Audio apps imitate that hall by looping sound through echo tubes mixed by a special matrix so it sounds rich instead of metallic.",
             "Output delay channels", "Input delay channels",
             "Orthogonal matrices keep reverb lush without ringing"),

            (.engineering, "Composite Laminate Stiffness (ABD)", "Materials Engineering", "6×6",
             "Combine stacked carbon-fiber ply angles into one matrix predicting bending and twisting strength.",
             "Carbon fiber is like gluing super-strong sheets of spaghetti noodles stacked in criss-cross directions—tough one way, bendy another. A 6×6 matrix blends all the glued layers together so engineers know whether a wing will stay rigid or twist.",
             "In-plane forces & moments", "Strains & curvatures",
             "Optimizes lightweight aerospace wings and racecar chassis"),

            (.engineering, "Phased-Array Radar Beamforming", "Radar & Sonar", "k×m",
             "Apply complex weight vectors across antenna arrays to steer beams electronically with no moving parts.",
             "Drop pebbles into a pond at slightly different beats and their ripples add up into one big wave aimed in any direction you choose. A beamforming matrix picks the exact timing for dozens of tiny antennas so radar can sweep the whole sky without moving a single hinge.",
             "Steered beam directions", "Array antenna elements",
             "Tracks weather storms and air traffic in milliseconds"),

            (.engineering, "Battery Cell Equivalent Models", "Energy Systems", "s×s",
             "State-space RC matrices estimate electric vehicle state-of-charge and internal cell temperature.",
             "You can't peek inside an electric car battery with a dipstick to see how much juice is left. Instead, tiny state matrices track voltage, temperature, and how hard you press the pedal to give an accurate remaining-miles gauge.",
             "Voltage & thermal states", "Current load inputs",
             "Extends EV battery lifespan and range prediction accuracy"),

            (.engineering, "Fluid Pressure-Velocity Solvers", "Computational Fluid Dynamics", "N×N",
             "Sparse linear systems enforce incompressible flow around airfoils, hulls, and HVAC ducts.",
             "Air rushing over a racecar is like millions of tiny invisible beads squeezing past each other—none of them can squish into the same spot. A giant matrix balances the push on every bead at once so computers can test car shapes without even building a wind tunnel.",
             "Fluid mesh cells", "Neighboring cell pressures",
             "A · p = b computes aerodynamic drag and lift forces"),

            (.engineering, "Satellite Attitude Quaternions & DCM", "Spacecraft Engineering", "3×3",
             "Direction cosine matrices orient solar panels toward the Sun and dishes toward Earth.",
             "Floating in space has no 'up' or 'down,' yet a satellite has to point its solar wings at the Sun and its camera straight at Earth. A 3×3 orientation grid translates between star-map directions and the satellite's own nose, belly, and wings.",
             "Spacecraft body axes", "Inertial star-tracker axes",
             "Maintains arc-second pointing accuracy in orbit"),

            (.engineering, "Distillation Column Stage Balances", "Chemical Engineering", "s×s",
             "Tridiagonal matrices link vapor and liquid compositions across every tray in a refinery tower.",
             "A distillation tower is like a tall stack of steaming soup pots where lighter vapors float up a floor and heavier drops drip down a floor. A matrix links every floor to the floors just above and below it so engineers separate pure ingredients cleanly.",
             "Column tray balances", "Stage compositions",
             "Optimizes fuel purity while cutting boiler energy use"),

            (.engineering, "Supply Chain Input–Output Tables", "Industrial Engineering", "p×p",
             "Leontief matrices calculate how much raw steel, silicon, and energy every factory sector needs.",
             "To build one bicycle, you need steel and rubber—and making steel needs electricity, which needs machinery made of steel! An input-output grid untangles that whole circle of dependencies so planners know how much of everything to produce.",
             "Supplying industries", "Consuming industries",
             "(I − A)⁻¹ · d solves total production needed for final demand"),

            (.engineering, "CNC Multi-Axis Toolpath Transforms", "Manufacturing", "4×4",
             "Convert CAD part geometry into coordinated 5-axis milling cutter positions and tilt angles.",
             "A robotic carving machine tilts both the block of metal and the spinning drill bit at the same time to sculpt curvy airplane parts. Multiplying by 4×4 move-and-tilt matrices keeps the cutting tip gliding smoothly right along the blueprint.",
             "Machine bed coordinates", "Part CAD coordinates",
             "Machines complex titanium turbine impellers to micron tolerances"),

            (.engineering, "Seismic Base-Isolation Design", "Earthquake Engineering", "n×n",
             "Coupled damping and stiffness matrices model rubber bearings decoupling skyscrapers from ground shaking.",
             "Imagine setting a tall LEGO tower on squishy rubber rollers so when the table shakes, the rollers wobble while the tower barely moves. Matrices simulate every floor's sway together so engineers size the rubber pads to keep real skyscrapers safe.",
             "Building floor accelerations", "Floor displacements",
             "Cuts peak structural forces by over 60% during tremors"),

            (.engineering, "Geodetic GPS Trilateration", "Surveying & Geomatics", "m×4",
             "Design matrices linearize satellite pseudorange equations to pinpoint receiver position and clock bias.",
             "GPS satellites yell out the time from space, and your phone listens for how long each yell took to arrive. A compact matrix combines clues from four or more satellites at once to pinpoint which sidewalk you are standing on.",
             "Visible GPS satellites", "x, y, z, and clock offset",
             "Least squares (AᵀA)⁻¹Aᵀb resolves location within meters"),

            (.engineering, "Active Noise Cancellation Filters", "Acoustics & DSP", "L×L",
             "Toeplitz autocorrelation matrices tune adaptive filters that cancel jet-engine drone in headphones.",
             "Noise-canceling headphones listen to airplane roar and play an exact upside-down sound wave so the two waves flatten each other into quiet! A matrix compares recent sound snapshots to sculpt that upside-down wave thousands of times a second.",
             "Filter tap delays", "Microphone error samples",
             "Wiener-Hopf R · w = p finds optimal anti-noise weights"),

            (.engineering, "Opto-Mechanical Tolerance Stacks", "Precision Engineering", "m×p",
             "Sensitivity matrices predict how micron-level lens tilts affect camera sharpness across the frame.",
             "Inside a phone camera are six tiny lenses stacked thinner than a fingernail, and bumping one by a hair's width can make photos blurry. A sensitivity grid shows which tiny bump matters most so factories know where to be extra careful.",
             "Image aberration metrics", "Mechanical assembly tolerances",
             "Guides smartphone camera lens manufacturing yield"),

            // MARK: - Math (51–74)
            (.math, "Systems of Linear Equations", "Linear Algebra", "m×n",
             "Pack dozens or millions of simultaneous equations into A·x = b and solve via Gaussian elimination.",
             "Suppose 2 apples and 1 banana cost $5, while 1 apple and 3 bananas cost $7—how much is each fruit? Putting those clues into a neat grid lets you solve two fruits or two million unknowns using the exact same clean elimination steps.",
             "Individual equations", "Unknown variables",
             "Row reduction turns tangled algebra into systematic steps"),

            (.math, "2D & 3D Geometric Rotations", "Geometry", "2×2 / 3×3",
             "Orthogonal matrices rotate vectors cleanly by any angle without stretching or distorting lengths.",
             "Imagine drawing a sticker on graph paper and spinning the whole page around the center pin. A tiny 2×2 rotation matrix is the instant recipe that tells you the new grid address of every dot without stretching or squishing your drawing.",
             "Rotated axes", "Original axes",
             "R(θ) = [[cos θ, −sin θ], [sin θ, cos θ]] rotates by θ"),

            (.math, "Reflections, Shears & Scaling", "Affine Geometry", "2×2",
             "Every linear distortion of the plane—mirroring, slanting, or stretching—corresponds to a 2×2 matrix.",
             "Think of drawing a cat on a stretchy rubber sheet: you can flip it like a mirror, stretch it twice as tall, or lean it sideways like italics. Every single one of those rubber-sheet moves is just a different 2×2 matrix of four numbers!",
             "Output coordinates", "Input coordinates",
             "|det(M)| tells you the exact factor by which area scales"),

            (.math, "Markov Chain Transitions", "Probability", "n×n",
             "Store probabilities of hopping from one state to another so matrix powers forecast long-term behavior.",
             "If today is sunny there's an 80% chance tomorrow is sunny, and if today is rainy there's a 50% chance tomorrow clears up. Put those odds into a grid and multiply it by itself seven times to forecast the weather a whole week from now!",
             "Current state", "Next state",
             "Pᵏ gives exact transition probabilities after k steps"),

            (.math, "Eigenvalues & Eigenvectors", "Spectral Theory", "n×n",
             "Find the special directions a transformation only stretches or flips rather than rotating away.",
             "When you stretch a rubber sheet, almost every arrow drawn on it tilts to a brand-new angle—except a few special arrows that keep pointing the exact same way and only get longer or shorter! Those special arrows are eigenvectors, and how much they stretch is their eigenvalue.",
             "Linear map outputs", "Linear map inputs",
             "A · v = λ · v unlocks stability, resonance, and PCA"),

            (.math, "Principal Component Analysis (PCA)", "Statistics", "d×d",
             "Diagonalize a covariance matrix to find the perpendicular axes capturing the most data variance.",
             "Imagine photographing a floating pancake in 3D: from the side it looks like a boring flat line, but from straight above you see its whole round shape! PCA uses a matrix to automatically find the best camera angle for viewing huge clouds of data.",
             "Data feature i", "Data feature j",
             "Compresses high-dimensional tables into clear 2D charts"),

            (.math, "Least-Squares Curve Fitting", "Numerical Analysis", "m×p",
             "Fit the closest possible line or polynomial through noisy experimental observations.",
             "If you measure how tall a plant grows each week, the dots won't sit in a perfectly straight line because real life is a bit wiggly. Matrix math finds the single best trend line that comes as close as possible to every dot at the same time.",
             "Observed data points", "Model basis terms (1, x, x²…)",
             "x̂ = (AᵀA)⁻¹Aᵀy minimizes squared prediction error"),

            (.math, "Graph Adjacency Matrices", "Graph Theory", "V×V",
             "Mark direct edges between vertices with 1s and 0s so multiplying the matrix counts multi-hop paths.",
             "Make a friendship chart with 1 if two kids know each other and 0 if they don't. Amazingly, multiplying that grid by itself instantly counts how many 'friend-of-a-friend' paths connect any two kids in the whole school!",
             "Starting vertex", "Ending vertex",
             "Entry (i, j) of Aᵏ equals the number of length-k walks"),

            (.math, "Graph Laplacian & Spectral Clustering", "Algebraic Graph Theory", "V×V",
             "Subtract adjacency from degree matrices to cut networks cleanly into natural communities.",
             "Imagine a tangled web of friendships with two cozy friend groups linked by only one or two bridges. Turning the web into a Laplacian matrix makes those natural groups pop right apart so computers can spot communities automatically.",
             "Network node i", "Network node j",
             "The second smallest eigenvector reveals the cleanest graph cut"),

            (.math, "Fast Fibonacci via Matrix Powers", "Number Theory", "2×2",
             "Raise [[1, 1], [1, 0]] to the nth power using binary exponentiation to compute F(n) in O(log n) steps.",
             "Normally, to find the 1,000th Fibonacci number you'd have to add pairs of numbers a thousand times in a row. Packing the rule into a tiny 2×2 matrix lets you square it just ten times—like taking giant seven-league-boot leaps straight to the answer!",
             "F(n+1), F(n)", "F(n), F(n−1)",
             "[[1,1],[1,0]]ⁿ leaps straight to the millionth Fibonacci number"),

            (.math, "Game Theory Payoff Matrices", "Economics & Math", "a×b",
             "Tabulate outcomes for every pair of player strategies to find Nash equilibria and mixed strategies.",
             "In Rock-Paper-Scissors, your score depends on both what you throw and what your friend throws at the same time. A payoff grid puts your moves on the rows and their moves on the columns so you can discover the smartest unbeatable strategy.",
             "Player 1 strategies", "Player 2 strategies",
             "Models auctions, rock-paper-scissors, and Prisoner's Dilemma"),

            (.math, "Linear Differential Equations", "Calculus", "n×n",
             "Convert coupled first-order ODEs into a matrix exponential that evolves all variables at once.",
             "Picture two playground swings tied together by a stretchy rope—pulling one makes the other start swinging too, back and forth! Putting both swings into one matrix lets you fast-forward their whole dance to any future second in one swoop.",
             "Derivative dx/dt", "State vector x(t)",
             "x(t) = exp(A·t) · x(0) solves springs, circuits, and orbits"),

            (.math, "Jacobian Local Linearization", "Multivariable Calculus", "m×n",
             "Collect all partial derivatives of a curved function to approximate it locally by a flat linear map.",
             "Earth is a giant curved ball, yet your backyard looks completely flat when you zoom in close! The Jacobian matrix is that zoomed-in flat map for any curvy math function, making tricky curved problems temporarily easy and straight.",
             "Output function components", "Input variables",
             "Drives Newton's method for solving nonlinear equations"),

            (.math, "Hessian Curvature Tests", "Optimization", "n×n",
             "Store all second partial derivatives to tell whether a critical point is a valley, peak, or saddle.",
             "Standing blindfolded on a flat spot on a hillside, you could be at the bottom of a bowl, the top of a dome, or the middle of a horse saddle. The Hessian matrix checks how the ground curves in every direction so you know right away if you've found the lowest valley.",
             "Derivative ∂/∂xᵢ", "Derivative ∂/∂xⱼ",
             "Positive-definite H guarantees a true local minimum"),

            (.math, "Quadratic Forms & Conic Sections", "Analytic Geometry", "2×2 / 3×3",
             "Rewrite ax² + bxy + cy² as xᵀAx to identify ellipses, hyperbolas, and tilted parabolas instantly.",
             "Slice an ice-cream cone at different angles and you get a circle, an oval, or a swooping curve. Packing the curve's equation into a small symmetric matrix instantly tells you which shape you got and which way it's tilted.",
             "Row vector xᵀ", "Column vector x",
             "Signs of A's eigenvalues classify the conic shape"),

            (.math, "Hill Cipher Polygraphic Encryption", "Classical Cryptography", "k×k",
             "Multiply blocks of letter numbers modulo 26 by an invertible key matrix to scramble messages.",
             "Turn A=0, B=1, C=2 into numbers, group letters into little chunks, and scramble them by multiplying by a secret key matrix. Only a friend who knows the opposite 'undo' matrix can unscramble the jumble back into your secret note!",
             "Ciphertext letter block", "Plaintext letter block",
             "Decryption multiplies by A⁻¹ mod 26"),

            (.math, "Singular Value Decomposition (SVD)", "Matrix Analysis", "m×n",
             "Factor any rectangular matrix into rotation, scaling, and rotation (U · Σ · Vᵀ).",
             "No matter how wild and tangled a grid of numbers looks, SVD proves it is really just three super-simple moves in a row: spin it, stretch it along straight axes, and spin it one more time. That makes giant messy tables much easier to shrink and understand.",
             "Left singular basis U", "Right singular basis Vᵀ",
             "The Swiss Army knife behind pseudoinverses and compression"),

            (.math, "Change-of-Basis Coordinates", "Abstract Linear Algebra", "n×n",
             "Translate vectors and operators effortlessly between skewed, rotated, or custom coordinate systems.",
             "Giving directions in a city can use 'north and east' or '3 blocks down Main Street and 2 blocks up Oak.' A change-of-basis matrix is the dictionary that translates any map address between two completely different street grids.",
             "New basis coordinates", "Old basis coordinates",
             "A' = P⁻¹ · A · P expresses the same map in a simpler frame"),

            (.math, "Determinants & Signed Volumes", "Multilinear Algebra", "n×n",
             "Measure how a linear transformation stretches area in 2D or volume in 3D, and whether it flips orientation.",
             "Draw a 1×1 square on a balloon and blow it up or stretch it into a slanted diamond—the determinant is one magic number that tells you how many times bigger the square's area became! If it hits zero, you squished the whole square flat into a line.",
             "Column basis vectors", "Coordinate dimensions",
             "det(A) = 0 signals the matrix collapses space and has no inverse"),

            (.math, "Vandermonde Polynomial Interpolation", "Approximation Theory", "n×n",
             "Find the unique degree-(n−1) polynomial passing exactly through n given data points.",
             "Two dots always determine one straight line, and three dots determine one smooth arch. A Vandermonde matrix takes any handful of dots you place and finds the exact smooth roller-coaster curve that passes right through every single one.",
             "Sample points xᵢ", "Powers 1, x, x², …, xⁿ⁻¹",
             "V · c = y solves polynomial coefficients directly"),

            (.math, "Simplex Linear Programming", "Operations Research", "m×n",
             "Pivot through matrix tableaus to maximize profit or minimize shipping cost under linear constraints.",
             "Imagine running a lemonade and cookie stand with limited lemons, sugar, and oven time, trying to earn the most allowance possible. The Simplex matrix hops neatly from corner to corner of your choices until it lands on the absolute best mix.",
             "Resource constraints", "Decision variables",
             "Schedules airlines, factory shifts, and delivery fleets"),

            (.math, "Projective Homographies", "Projective Geometry", "3×3",
             "Map any quadrilateral onto another in homogeneous coordinates—capturing true perspective warping.",
             "Snap a photo of a rectangular poster from the side and it looks like a slanted trapezoid in your picture. A 3×3 homography matrix knows how to un-slant that trapezoid right back into a crisp, flat rectangle—just like a document scanner app!",
             "Destination (x', y', w')", "Source (x, y, 1)",
             "Straightens photographed documents and stitches panoramas"),

            (.math, "Covariance & Portfolio Risk", "Financial Mathematics", "n×n",
             "Capture how every pair of stocks moves together so investors minimize volatility for a target return.",
             "If you sell both umbrellas and sunglasses, rainy days boost umbrellas while sunny days boost sunglasses—so your money stays steady either way! A covariance matrix tracks which investments rise and fall together so people don't put all their eggs in one basket.",
             "Asset i returns", "Asset j returns",
             "wᵀ · Σ · w computes total portfolio variance"),

            (.math, "Finite-Difference PDE Stencils", "Applied Mathematics", "N×N",
             "Replace smooth derivatives on a grid with banded matrices to simulate waves, soap films, and pricing.",
             "To predict ripples across a pond, a computer can't check every infinitely tiny spot, so it checks a checkerboard of points instead. Each point's next height depends on its four neighbors, turning the whole rippling pond into one big tidy matrix equation.",
             "Grid points", "Neighboring stencil weights",
             "Turns partial differential equations into fast linear algebra"),

            // MARK: - Computing (75–99)
            (.computing, "3D Graphics MVP Pipeline", "Computer Graphics", "4×4",
             "Multiply Model, View, and Projection matrices on GPUs millions of times per second to render 3D games.",
             "A video game world is 3D, yet your iPad screen is completely flat! Every split second, three 4×4 matrices place each dragon in the world, move the camera around it, and squish faraway things smaller so it looks truly 3D on glass.",
             "Screen clip coordinates", "Local 3D mesh vertices",
             "v_screen = P · V · M · v_local draws every frame at 120 fps"),

            (.computing, "Neural Network Dense Layers", "Deep Learning", "o×i",
             "Every fully connected AI layer is a matrix multiply of learned weights plus a bias vector.",
             "Think of an AI brain as teams of tiny judges voting on whether a photo shows a cat—one looks for pointy ears, another for whiskers, another for soft fur. A weight matrix holds how much each judge's vote counts, and multiplying adds up the whole team's decision at once.",
             "Output neurons", "Input features",
             "y = σ(W · x + b) runs at trillions of ops/sec on Neural Engines"),

            (.computing, "Transformer Self-Attention", "Large Language Models", "T×T",
             "Multiply Query and Key matrices to score how strongly every word in a sentence attends to every other.",
             "In 'The trophy didn't fit in the suitcase because it was too big,' you immediately know 'it' means the trophy, not the suitcase! An attention matrix gives every word a score for how closely it should look at every other word to figure out what the sentence means.",
             "Query token position", "Key token position",
             "softmax(Q·Kᵀ / √d) · V powers modern AI assistants"),

            (.computing, "Image Convolution Kernels", "Computer Vision", "3×3 / 5×5",
             "Slide small weight matrices over pixel grids to sharpen photos, blur backgrounds, or detect edges.",
             "Picture sliding a tiny 3×3 magnifying window over every pixel in a photo and blending each dot with its eight neighbors using a mini recipe grid. One recipe makes the photo soft and blurry, while another recipe makes edges pop out like a comic-book outline!",
             "Vertical kernel offsets", "Horizontal kernel offsets",
             "Sobel, Gaussian, and CNN filters all start as tiny matrices"),

            (.computing, "Google PageRank Web Authority", "Search Engines", "W×W",
             "Model a random web surfer clicking hyperlinks as a massive transition matrix to rank important pages.",
             "Imagine millions of people clicking random links across the internet all day long—the most helpful websites are the ones everyone keeps landing on! PageRank turns all those links into a giant matrix to find which pages attract the biggest crowd.",
             "Destination webpage", "Linking webpage",
             "The dominant eigenvector scores every page's authority"),

            (.computing, "Collaborative Filtering Recommendations", "Recommender Systems", "u×i",
             "Factor a sparse user-by-movie rating matrix into low-rank taste vectors to predict what you'll watch next.",
             "Picture a giant chart with every person as a row and every movie as a column, full of blank squares for movies you haven't seen yet. Matrix factoring spots patterns—like people who love space adventures—and fills in the blanks to suggest your next favorite movie!",
             "Users", "Movies, songs, or products",
             "R ≈ U · Vᵀ fills in missing ratings automatically"),

            (.computing, "JPEG & Video DCT Compression", "Media Compression", "8×8",
             "Multiply 8×8 pixel blocks by the Discrete Cosine Transform matrix to discard invisible high frequencies.",
             "Your eyes notice big splashes of color way more than tiny invisible speckles. JPEG chops every photo into 8×8 tiles, multiplies each tile by a special pattern matrix, and throws away the tiny speckles you'd never miss so the photo takes 10× less storage!",
             "Spatial frequency rows", "Spatial frequency columns",
             "C · B · Cᵀ shrinks photos 10× with barely noticeable loss"),

            (.computing, "SVD Image Compression", "Signal Processing", "h×w",
             "Keep only the top k singular values of a photo matrix to reconstruct recognizable images from far fewer numbers.",
             "A black-and-white photo is literally just a big grid of brightness numbers from dark to bright. SVD sorts the picture's shapes from boldest strokes down to tiniest smudges so you can keep only the main strokes and still see a crisp picture with far fewer numbers.",
             "Image pixel rows", "Image pixel columns",
             "A_k = U_k · Σ_k · V_kᵀ trades crispness for tiny file size"),

            (.computing, "Skeletal Character Skinning", "Game Development", "4×4",
             "Blend bone transformation matrices for each 3D vertex so animated characters bend elbows and knees smoothly.",
             "Video game characters have an invisible stick-figure skeleton hidden inside their costume. Each bone carries a 4×4 move-and-bend matrix, and the character's sleeve blends the elbow and shoulder matrices together so the cloth stretches smoothly instead of cracking!",
             "World bone pose", "Bind-pose vertex",
             "Weighted sums of bone matrices bring game characters to life"),

            (.computing, "Camera Calibration Intrinsics", "Augmented Reality", "3×3",
             "Encode focal length and optical center so ARKit aligns virtual objects accurately onto real tables.",
             "To make a virtual dinosaur look like it is truly standing on your kitchen table, your iPad has to know how wide its camera lens sees. A tiny 3×3 camera matrix converts real-world inches in your room straight into exact pixel spots on your screen.",
             "2D image pixel (u, v, 1)", "3D camera ray (X, Y, Z)",
             "K maps real-world meters directly onto iPad screen pixels"),

            (.computing, "Color Space Conversion (RGB ↔ YCbCr)", "Display & Imaging", "3×3",
             "Multiply pixel color vectors by 3×3 matrices to convert between Display P3, sRGB, and video luminance.",
             "Every color on a screen is mixed from three paint tubes: Red, Green, and Blue, though different screens and video files mix them slightly differently. A 3×3 color-mixing matrix translates each pixel's recipe so a red apple looks the exact same red on every screen.",
             "Output color channels", "Input color channels",
             "Ensures true-to-life color across cameras, TVs, and phones"),

            (.computing, "Reed–Solomon Error Correction", "Data Storage & QR Codes", "n×k",
             "Generator and parity-check matrices over finite fields recover scratched CDs, SSD blocks, and QR codes.",
             "Ever notice a QR code still scans even if a smudge covers part of it? Before printing, a clever math matrix adds extra backup puzzle pieces so even if a few pieces get scratched away, the phone can rebuild the exact original message!",
             "Encoded codeword symbols", "Original data symbols",
             "H · c = 0 detects and repairs corrupted bytes automatically"),

            (.computing, "AES MixColumns Cipher Step", "Modern Cryptography", "4×4",
             "Multiply 4×4 byte state grids in Galois Field GF(2⁸) to diffuse every plaintext bit across the entire block.",
             "To keep your passwords safe online, AES arranges pieces of your message in a 4×4 grid and scrambles every column by multiplying with a secret mixer matrix. Changing even one tiny letter completely scrambles the whole grid so eavesdroppers see pure nonsense.",
             "Output byte rows", "Input byte columns",
             "Protects HTTPS traffic, Wi-Fi, and device storage worldwide"),

            (.computing, "Fast Fourier Transform (FFT)", "Audio & Signal Processing", "N×N",
             "Factor the dense DFT matrix into sparse butterfly matrices to analyze audio frequencies in O(N log N) time.",
             "Hearing a piano chord is like tasting a smoothie and naming every fruit blended inside! The FFT breaks a huge sound-analyzing matrix into clever mini-steps so apps can instantly list every musical note hiding inside a recording.",
             "Frequency bins", "Time-domain audio samples",
             "Powers tuners, spectrum analyzers, MP3s, and Shazam"),

            (.computing, "Rigid-Body Physics Constraints", "Physics Engines", "c×6n",
             "Jacobian constraint matrices solve contact forces and hinges so stacked boxes don't sink through floors.",
             "When you knock over a stack of wooden blocks in a game, every block pushes against the blocks touching it all at the exact same instant. A constraint matrix solves all those pushes together in a blink so blocks bounce realistically instead of melting through the floor.",
             "Active collision contacts", "Body linear & angular velocities",
             "J · M⁻¹ · Jᵀ · λ = b resolves collisions every 16 ms"),

            (.computing, "Document TF–IDF & Latent Semantics", "Natural Language Processing", "t×d",
             "Count weighted words across documents to measure topic similarity and power semantic search.",
             "Make a giant table counting how often words like 'rocket,' 'planet,' or 'recipe' show up in every book at the library. Comparing columns in that grid lets a search engine instantly find books on the same topic—even when they don't share the exact same title!",
             "Vocabulary terms", "Documents",
             "Cosine similarity between columns finds related articles"),

            (.computing, "Simultaneous Localization & Mapping", "AR & Robotics", "m×m",
             "Large sparse pose-graph matrices reconcile thousands of camera keyframes into one consistent 3D map.",
             "Imagine a robot vacuum exploring a house in the dark, remembering where it saw the couch and the doorway so it doesn't get confused when it loops back around. A big map matrix ties all those landmarks together so the robot draws an accurate floor plan.",
             "Robot poses & landmarks", "Relative odometry constraints",
             "Lets robots and AR headsets map rooms without drifting"),

            (.computing, "Lattice-Based Post-Quantum Crypto", "Cybersecurity", "m×n",
             "Learning With Errors hides secret keys inside noisy modular matrix products thought safe from quantum attacks.",
             "Multiply a public matrix by your secret PIN, then sprinkle a tiny pinch of random fuzz onto every answer. Checking the answer with the secret PIN is easy, yet even a giant future quantum computer can't wipe off the fuzz to steal your PIN!",
             "Public sample equations", "Secret key coordinates",
             "b = A · s + e mod q underpins NIST's ML-KEM standard"),

            (.computing, "Ray Tracing Normal Transforms", "Rendering", "3×3",
             "Apply the inverse-transpose of a model matrix so surface lighting normals stay perpendicular after scaling.",
             "To know how shiny a 3D ball looks, a computer checks which way each tiny patch of its surface faces the lamp. If you squish the ball into an egg, a special 3×3 'undo-and-flip' matrix keeps those tiny surface arrows pointing straight out so reflections look real.",
             "World-space surface normal", "Local-space surface normal",
             "(M⁻¹)ᵀ · n produces crisp reflections and realistic shadows"),

            (.computing, "Confusion Matrices for Model Eval", "Machine Learning", "c×c",
             "Cross-tabulate true labels against predicted classes to diagnose precision, recall, and misclassifications.",
             "Suppose a robot sorts photos of cats, dogs, and foxes, and you grade its test on a scorecard grid: real animals on the rows, robot guesses on the columns. The diagonal shows every right answer, and off-diagonal squares reveal if it keeps mixing up foxes with dogs!",
             "Actual ground-truth class", "Model predicted class",
             "Diagonal entries are correct hits; off-diagonals reveal mistakes"),

            (.computing, "Dynamic Programming & Min-Plus Paths", "Algorithms", "V×V",
             "Replace (+, ×) with (min, +) matrix multiplication to compute shortest routes between every pair of cities.",
             "Write down the driving time between every pair of neighboring towns in a grid. By swapping 'add' for 'pick the shorter road' and 'multiply' for 'add two legs together,' matrix multiplication magically discovers the fastest route between EVERY pair of towns!",
             "Source city", "Destination city",
             "Tropical matrix powers solve all-pairs shortest paths"),

            (.computing, "2D UI Layer Transforms (Core Animation)", "App & Web UI", "3×3 / 4×4",
             "Every SwiftUI scale, rotation, spring tilt, and CSS transform composes into a single transform matrix.",
             "When an app icon zooms open, tilts gently, or slides smoothly across your screen, your iPad doesn't redraw every button by hand. It multiplies the button's corners by one tiny transform matrix so animations glide like butter.",
             "Screen view coordinates", "Local view coordinates",
             "CGAffineTransform & CATransform3D keep scrolling silky smooth"),

            (.computing, "Word Embeddings & Vector Search", "AI & Databases", "V×d",
             "Store dense semantic coordinates for every word so dot products measure meaning similarity instantaneously.",
             "AI puts every word in the dictionary at its own spot on a giant meaning map—so 'puppy' and 'kitten' live right next door, while 'airplane' lives across town. All those addresses sit in one giant matrix so multiplying finds similar ideas in a flash!",
             "Dictionary tokens", "Learned semantic dimensions",
             "king − man + woman ≈ queen emerges from embedding geometry"),

            (.computing, "Panorama & Document Perspective Warp", "Computational Photography", "3×3",
             "Solve a 3×3 homography from matched keypoints to align overlapping handheld photos seamlessly.",
             "When you sweep your phone across a mountain range to take a panorama, each snapshot is angled slightly differently. A 3×3 warping matrix bends every snapshot gently so the mountain ridges line up seamlessly with zero awkward seams.",
             "Panorama canvas pixels", "Source photo pixels",
             "Stitches sweeping wide-angle vistas on your phone"),

            (.computing, "Quantum Circuit Simulators", "Scientific Computing", "2ⁿ×2ⁿ",
             "Tensor products of gate matrices simulate small quantum algorithms on classical GPUs before hardware runs.",
             "Real quantum computers are rare and chilly as outer space, so scientists first rehearse their quantum recipes on ordinary supercomputers. They combine tiny 2×2 gate grids into one huge giant matrix to test whether a quantum trick works before booking real lab time!",
             "Full multi-qubit amplitudes", "Initial state amplitudes",
             "Benchmarks quantum chemistry and optimization circuits")
        ]

        let concreteExamples = MatrixExamplesConcreteData.all
        precondition(concreteExamples.count == raw.count, "Concrete example count must match 99 uses")

        return raw.enumerated().map { idx, item in
            MatrixUseExample(
                number: idx + 1,
                domain: item.0,
                title: item.1,
                subfield: item.2,
                matrixShape: item.3,
                summary: item.4,
                eli5: item.5,
                rowsMeaning: item.6,
                colsMeaning: item.7,
                operationNote: item.8,
                concreteExample: concreteExamples[idx]
            )
        }
    }()

    static func count(for domain: MatrixDomain) -> Int {
        all.filter { $0.domain == domain }.count
    }
}
