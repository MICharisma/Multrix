//
//  MatrixExamplesConcreteData.swift
//  Multrix
//

import Foundation

struct MatrixConcreteExample: Hashable, Sendable {
    let matrixA: [[Int]]
    let matrixB: [[Int]]
    let matrixALabel: String
    let matrixBLabel: String
    let note: String

    var rowsA: Int { matrixA.count }
    var shared: Int { matrixA.first?.count ?? 0 }
    var colsB: Int { matrixB.first?.count ?? 0 }

    func product() -> [[Int]] {
        guard rowsA > 0,
              shared > 0,
              colsB > 0,
              matrixB.count == shared,
              matrixA.allSatisfy({ $0.count == shared }),
              matrixB.allSatisfy({ $0.count == colsB }) else {
            return []
        }

        var result = Array(repeating: Array(repeating: 0, count: colsB), count: rowsA)
        for i in 0..<rowsA {
            for j in 0..<colsB {
                var sum = 0
                for k in 0..<shared {
                    sum += matrixA[i][k] * matrixB[k][j]
                }
                result[i][j] = sum
            }
        }
        return result
    }
}

enum MatrixExamplesConcreteData {
    static let all: [MatrixConcreteExample] = science + engineering + math + computing

    // MARK: - Science (1–25)
    private static let science: [MatrixConcreteExample] = [
        // 1. Quantum State Gates
        MatrixConcreteExample(
            matrixA: [[1, 1], [1, -1]],
            matrixB: [[1], [0]],
            matrixALabel: "Hadamard (√2·H)",
            matrixBLabel: "Qubit |0⟩",
            note: "Scaled Hadamard gate maps |0⟩ to [1, 1]ᵀ—an equal superposition of |0⟩ and |1⟩."
        ),
        // 2. Pauli Spin Matrices
        MatrixConcreteExample(
            matrixA: [[0, 1], [1, 0]],
            matrixB: [[1], [0]],
            matrixALabel: "Pauli σₓ",
            matrixBLabel: "Spin-Up |↑⟩",
            note: "Pauli-X bit-flip matrix turns a spin-up electron [1, 0]ᵀ cleanly into spin-down [0, 1]ᵀ."
        ),
        // 3. Lorentz Spacetime Boosts
        MatrixConcreteExample(
            matrixA: [[5, -4], [-4, 5]],
            matrixB: [[3], [0]],
            matrixALabel: "Boost γ=5/3 (×3)",
            matrixBLabel: "Event (ct, x)",
            note: "Scaled Lorentz boost at v = 0.8c transforms a stationary clock tick into dilated time and shifted space."
        ),
        // 4. Ray-Transfer Optics (ABCD)
        MatrixConcreteExample(
            matrixA: [[1, 3], [0, 1]],
            matrixB: [[2], [1]],
            matrixALabel: "Free Space d=3",
            matrixBLabel: "Ray (h, θ)",
            note: "Free-space ABCD matrix advances a ray of height 2 and slope 1 across distance d = 3 to height 5."
        ),
        // 5. Leslie Population Projections
        MatrixConcreteExample(
            matrixA: [[0, 2, 1], [1, 0, 0], [0, 1, 0]],
            matrixB: [[10], [6], [4]],
            matrixALabel: "Leslie Matrix",
            matrixBLabel: "Ages [J, A, E]",
            note: "Adults have 2 babies and elders 1 while cohorts age up, projecting [10, 6, 4]ᵀ to [16, 10, 6]ᵀ."
        ),
        // 6. Stoichiometric Reaction Balancing
        MatrixConcreteExample(
            matrixA: [[-1, 1, 0], [-1, 0, 1], [-3, 1, 2]],
            matrixB: [[1], [1], [1]],
            matrixALabel: "Atoms (Ca, C, O)",
            matrixBLabel: "Moles [1, 1, 1]",
            note: "Stoichiometric matrix for CaCO₃ → CaO + CO₂ yields [0, 0, 0]ᵀ, proving every atom is conserved."
        ),
        // 7. DNA Substitution Models
        MatrixConcreteExample(
            matrixA: [[9, 1], [1, 9]],
            matrixB: [[9, 1], [1, 9]],
            matrixALabel: "Purine A↔G (×10)",
            matrixBLabel: "2nd Epoch (×10)",
            note: "Jukes–Cantor purine matrix (×10) has 90% conservation; squaring yields 82% conservation over two steps."
        ),
        // 8. Gene Expression Profiles
        MatrixConcreteExample(
            matrixA: [[8, 2, 1], [1, 7, 2], [2, 1, 9]],
            matrixB: [[1], [1], [1]],
            matrixALabel: "Genes × Tissues",
            matrixBLabel: "Sample Sum",
            note: "Three genes across three tissue samples multiplied by [1, 1, 1]ᵀ totals each gene's overall activity."
        ),
        // 9. Epidemic Contact Mixing
        MatrixConcreteExample(
            matrixA: [[6, 2], [2, 4]],
            matrixB: [[3], [2]],
            matrixALabel: "Daily Contacts",
            matrixBLabel: "Cases [K, A]",
            note: "Age-group contact grid (kids vs adults) projects next-generation exposures from current infections."
        ),
        // 10. Molecular Inertia Tensor
        MatrixConcreteExample(
            matrixA: [[4, 0, 0], [0, 2, 0], [0, 0, 6]],
            matrixB: [[1], [3], [2]],
            matrixALabel: "Inertia Tensor I",
            matrixBLabel: "Spin Vector ω",
            note: "Diagonal principal inertia tensor scales angular velocity ω = [1, 3, 2]ᵀ into angular momentum [4, 6, 12]ᵀ."
        ),
        // 11. Seismic Wave Propagation
        MatrixConcreteExample(
            matrixA: [[6, 2, 2], [2, 6, 2], [2, 2, 4]],
            matrixB: [[2], [1], [1]],
            matrixALabel: "Rock Stiffness C",
            matrixBLabel: "Strain ε",
            note: "Anisotropic crustal stiffness matrix maps rock strain [2, 1, 1]ᵀ into coupled seismic stress σ = C·ε."
        ),
        // 12. Atmospheric Radiative Transfer
        MatrixConcreteExample(
            matrixA: [[7, 2, 0], [2, 6, 2], [0, 2, 8]],
            matrixB: [[10], [5], [2]],
            matrixALabel: "Layer Mix (×10)",
            matrixBLabel: "Layer Heat",
            note: "Tridiagonal 3-layer sky matrix (×10) exchanges infrared warmth strictly between neighboring altitude bands."
        ),
        // 13. Ocean Circulation Transport
        MatrixConcreteExample(
            matrixA: [[7, 1, 2], [2, 7, 1], [1, 2, 7]],
            matrixB: [[10], [6], [4]],
            matrixALabel: "Flux Grid (×10)",
            matrixBLabel: "Box Heat",
            note: "Mass-conserving 3-box ocean matrix (each column sums to 10) circulates heat across global basins."
        ),
        // 14. Neural Connectivity (Connectomes)
        MatrixConcreteExample(
            matrixA: [[0, 3, 1], [2, 0, 4], [1, 2, 0]],
            matrixB: [[2], [1], [3]],
            matrixALabel: "Connectome W",
            matrixBLabel: "Region Firing",
            note: "Directed brain-region connectivity matrix sums weighted incoming signals for each cortical hub."
        ),
        // 15. Crystallographic Symmetry Operations
        MatrixConcreteExample(
            matrixA: [[0, -1, 0], [1, 0, 0], [0, 0, 1]],
            matrixB: [[2], [1], [3]],
            matrixALabel: "90° Z-Symmetry",
            matrixBLabel: "Atom (2, 1, 3)",
            note: "Four-fold tetragonal crystal rotation maps lattice atom (2, 1, 3) to (−1, 2, 3) around the z-axis."
        ),
        // 16. Protein Distance Maps
        MatrixConcreteExample(
            matrixA: [[0, 4, 7], [4, 0, 4], [7, 4, 0]],
            matrixB: [[1], [1], [1]],
            matrixALabel: "Distances (Å)",
            matrixBLabel: "Residue Sum",
            note: "Symmetric 3-residue Euclidean distance matrix (zero diagonal) totals each amino acid's fold separation."
        ),
        // 17. Radioactive Decay Chains
        MatrixConcreteExample(
            matrixA: [[6, 0, 0], [4, 7, 0], [0, 3, 10]],
            matrixB: [[10], [0], [0]],
            matrixALabel: "Decay Step (×10)",
            matrixBLabel: "Isotopes [P,D,S]",
            note: "Lower-triangular decay matrix (×10) moves 40% of parent to daughter while keeping total atom count fixed."
        ),
        // 18. Food-Web Interaction Strengths
        MatrixConcreteExample(
            matrixA: [[-1, -2, 0], [2, -1, -2], [0, 1, -1]],
            matrixB: [[2], [1], [1]],
            matrixALabel: "Reef Jacobian",
            matrixBLabel: "Species Shift",
            note: "Predator–prey Jacobian couples algae, herbivore, and shark shifts to test trophic cascade balance."
        ),
        // 19. Astronomical Sky Coordinate Transforms
        MatrixConcreteExample(
            matrixA: [[0, 0, 1], [1, 0, 0], [0, 1, 0]],
            matrixB: [[3], [4], [5]],
            matrixALabel: "Mount Frame R",
            matrixBLabel: "Star (x, y, z)",
            note: "Orthogonal axis-rotation matrix converts star vector [3, 4, 5]ᵀ directly into telescope mount axes."
        ),
        // 20. Metabolic Flux Balance Analysis
        MatrixConcreteExample(
            matrixA: [[-1, 0, 0], [2, -1, 0], [2, 3, -1]],
            matrixB: [[1], [2], [8]],
            matrixALabel: "Metabolic S",
            matrixBLabel: "Fluxes [1, 2, 8]",
            note: "Pathway stoichiometry balances internal pyruvate and ATP production to 0 at steady-state flux [1, 2, 8]ᵀ."
        ),
        // 21. Polarized Light Jones Calculus
        MatrixConcreteExample(
            matrixA: [[1, 0], [0, 0]],
            matrixB: [[4], [3]],
            matrixALabel: "H-Polarizer P",
            matrixBLabel: "Beam [Ex, Ey]",
            note: "Orthogonal projection onto the horizontal axis passes Ex = 4 untouched and blocks Ey = 3 completely."
        ),
        // 22. Normal Modes of Molecular Vibration
        MatrixConcreteExample(
            matrixA: [[2, -1], [-1, 2]],
            matrixB: [[1], [-1]],
            matrixALabel: "Spring Matrix K",
            matrixBLabel: "Stretch Mode",
            note: "Coupled 2-atom spring matrix scales the antisymmetric stretch [1, −1]ᵀ by eigenvalue λ = 3."
        ),
        // 23. Pharmacokinetic Compartment Models
        MatrixConcreteExample(
            matrixA: [[5, 0], [4, 7]],
            matrixB: [[10], [0]],
            matrixALabel: "Transfer (×10)",
            matrixBLabel: "Dose [Gut, Blood]",
            note: "Two-compartment transfer (×10): 40% of an oral dose enters blood while 30% of blood clears each hour."
        ),
        // 24. Gravitational Lensing Magnification
        MatrixConcreteExample(
            matrixA: [[2, 1], [1, 2]],
            matrixB: [[3], [1]],
            matrixALabel: "Lensing A",
            matrixBLabel: "Source Angle",
            note: "Symmetric convergence-and-shear Jacobian (det = 3) magnifies and stretches background starlight into an arc."
        ),
        // 25. Magnetic Resonance Spin Echoes
        MatrixConcreteExample(
            matrixA: [[1, 0, 0], [0, -1, 0], [0, 0, -1]],
            matrixB: [[0], [4], [2]],
            matrixALabel: "180° X-Pulse",
            matrixBLabel: "Spin Vector M",
            note: "180° MRI refocusing rotation inverts My and Mz while keeping Mx fixed to echo dephased proton spins."
        )
    ]

    // MARK: - Engineering (26–50)
    private static let engineering: [MatrixConcreteExample] = [
        // 26. Finite Element Stiffness Analysis
        MatrixConcreteExample(
            matrixA: [[2, -1, 0], [-1, 2, -1], [0, -1, 2]],
            matrixB: [[1], [2], [1]],
            matrixALabel: "Truss Stiffness K",
            matrixBLabel: "Deflections u",
            note: "Tridiagonal 3-node stiffness matrix computes nodal restoring forces f = K·u = [0, 2, 0]ᵀ along a beam."
        ),
        // 27. Robot Arm Forward Kinematics
        MatrixConcreteExample(
            matrixA: [[0, -1, 4], [1, 0, 2], [0, 0, 1]],
            matrixB: [[1], [0], [1]],
            matrixALabel: "Joint Transform",
            matrixBLabel: "Gripper (1,0,1)",
            note: "Homogeneous joint matrix rotates 90° and translates by (4, 2), placing gripper point (1, 0) at (4, 3)."
        ),
        // 28. State-Space Control Systems
        MatrixConcreteExample(
            matrixA: [[1, 1], [0, 1]],
            matrixB: [[2], [3]],
            matrixALabel: "Dynamics A",
            matrixBLabel: "State [x, v]",
            note: "Discrete double-integrator advances position x = 2 by velocity v = 3 over one step to reach [5, 3]ᵀ."
        ),
        // 29. Kalman Filter Sensor Fusion
        MatrixConcreteExample(
            matrixA: [[7, 3], [0, 10]],
            matrixB: [[20], [30]],
            matrixALabel: "Gain Blend (×10)",
            matrixBLabel: "[Model, GPS]",
            note: "Blends 70% predicted position (20) with 30% GPS reading (30) to yield fused estimate 230 (23.0)."
        ),
        // 30. Kirchhoff Circuit Nodal Analysis
        MatrixConcreteExample(
            matrixA: [[3, -1], [-1, 2]],
            matrixB: [[4], [2]],
            matrixALabel: "Conductance G",
            matrixBLabel: "Voltages [v₁,v₂]",
            note: "Symmetric 2-node conductance matrix converts node voltages [4V, 2V]ᵀ into branch currents [10A, 0A]ᵀ."
        ),
        // 31. MIMO Wireless Channel Matrices
        MatrixConcreteExample(
            matrixA: [[2, 1], [1, -2]],
            matrixB: [[3], [1]],
            matrixALabel: "2×2 Channel H",
            matrixBLabel: "Tx Streams x",
            note: "Orthogonal 2×2 antenna channel mixes two simultaneous transmit symbols into receive signals [7, 1]ᵀ."
        ),
        // 32. Two-Port S-Parameter Networks
        MatrixConcreteExample(
            matrixA: [[1, 9], [9, 1]],
            matrixB: [[10], [0]],
            matrixALabel: "S-Params (×10)",
            matrixBLabel: "Incident Waves",
            note: "Low-loss RF filter (×10) reflects only 10% back at Port 1 while transmitting 90% cleanly to Port 2."
        ),
        // 33. Heat Conduction Grid Solvers
        MatrixConcreteExample(
            matrixA: [[2, 1, 0], [1, 2, 1], [0, 1, 2]],
            matrixB: [[8], [4], [0]],
            matrixALabel: "Thermal Mix (×4)",
            matrixBLabel: "Node Temps",
            note: "Discrete heat-diffusion stencil (×4) blends each chip node's temperature with its left and right neighbors."
        ),
        // 34. Power Grid Load Flow (Y-Bus)
        MatrixConcreteExample(
            matrixA: [[4, -2, -2], [-2, 3, -1], [-2, -1, 3]],
            matrixB: [[10], [9], [8]],
            matrixALabel: "3-Bus Y-Matrix",
            matrixBLabel: "Bus Voltages",
            note: "Zero-row-sum Y-Bus admittance matrix computes net current injected across three linked substations."
        ),
        // 35. Origin–Destination Traffic Demand
        MatrixConcreteExample(
            matrixA: [[2, 5, 3], [4, 1, 2], [1, 3, 2]],
            matrixB: [[1], [1], [1]],
            matrixALabel: "Trips (×100)",
            matrixBLabel: "All Zones",
            note: "3-zone commuter matrix multiplied by [1, 1, 1]ᵀ totals every neighborhood's outbound morning trips."
        ),
        // 36. Aircraft Stability Derivatives
        MatrixConcreteExample(
            matrixA: [[-2, 1], [-1, -3]],
            matrixB: [[2], [1]],
            matrixALabel: "Pitch Damping",
            matrixBLabel: "Gust [α, q]",
            note: "Negative diagonal stability derivatives push perturbed angle-of-attack and pitch rate back to level flight."
        ),
        // 37. Modal Vibration Analysis
        MatrixConcreteExample(
            matrixA: [[3, -1], [-1, 3]],
            matrixB: [[1], [1]],
            matrixALabel: "Modal Stiffness",
            matrixBLabel: "In-Phase Mode",
            note: "Symmetric 2-DOF stiffness matrix scales in-phase mode [1, 1]ᵀ by ω² = 2 (the fundamental sway mode)."
        ),
        // 38. Acoustic Room Impulse Mixing
        MatrixConcreteExample(
            matrixA: [[1, 1], [1, -1]],
            matrixB: [[4], [2]],
            matrixALabel: "FDN Mixer",
            matrixBLabel: "Echo Channels",
            note: "Orthogonal feedback-delay matrix scatters two echo taps smoothly into dense, ringing-free reverb."
        ),
        // 39. Composite Laminate Stiffness (ABD)
        MatrixConcreteExample(
            matrixA: [[8, 2, 0], [2, 6, 0], [0, 0, 3]],
            matrixB: [[2], [1], [1]],
            matrixALabel: "Ply Stiffness",
            matrixBLabel: "Strain [εx,εy,γ]",
            note: "Orthotropic carbon-fiber stiffness matrix resists axial stretch strongly while decoupling pure shear."
        ),
        // 40. Phased-Array Radar Beamforming
        MatrixConcreteExample(
            matrixA: [[1, 1, 1], [1, 0, -1], [1, -2, 1]],
            matrixB: [[4], [4], [4]],
            matrixALabel: "Beam Weights",
            matrixBLabel: "3 Antennas",
            note: "Steering matrix boosts an aligned boresight signal to 12 while cancelling both off-axis sidelobes to 0."
        ),
        // 41. Battery Cell Equivalent Models
        MatrixConcreteExample(
            matrixA: [[10, 0], [0, 8]],
            matrixB: [[90], [10]],
            matrixALabel: "RC Step (×10)",
            matrixBLabel: "[SoC, V_rc]",
            note: "State-space RC battery step (×10) preserves state-of-charge while polarization voltage relaxes by 20%."
        ),
        // 42. Fluid Pressure-Velocity Solvers
        MatrixConcreteExample(
            matrixA: [[4, -1, 0], [-1, 4, -1], [0, -1, 4]],
            matrixB: [[2], [3], [2]],
            matrixALabel: "Pressure Poisson",
            matrixBLabel: "Cell Pressures",
            note: "Diagonally dominant pressure-Poisson stencil enforces incompressible balance across adjacent fluid cells."
        ),
        // 43. Satellite Attitude Quaternions & DCM
        MatrixConcreteExample(
            matrixA: [[0, 1, 0], [-1, 0, 0], [0, 0, 1]],
            matrixB: [[1], [0], [0]],
            matrixALabel: "Yaw 90° DCM",
            matrixBLabel: "Sun Vector",
            note: "Direction cosine matrix rotates inertial Sun vector [1, 0, 0]ᵀ into spacecraft body frame [0, −1, 0]ᵀ."
        ),
        // 44. Distillation Column Stage Balances
        MatrixConcreteExample(
            matrixA: [[3, -1, 0], [-1, 3, -1], [0, -1, 3]],
            matrixB: [[2], [4], [6]],
            matrixALabel: "3-Tray Balance",
            matrixBLabel: "Stage Vapors",
            note: "Tridiagonal tray-balance matrix couples rising vapor and falling liquid across three refinery stages."
        ),
        // 45. Supply Chain Input–Output Tables
        MatrixConcreteExample(
            matrixA: [[8, -2], [-1, 9]],
            matrixB: [[10], [10]],
            matrixALabel: "Leontief I−A (×10)",
            matrixBLabel: "Gross Output",
            note: "Leontief (I − A) table (×10) deducts inter-industry inputs from gross output to leave net supply [60, 80]ᵀ."
        ),
        // 46. CNC Multi-Axis Toolpath Transforms
        MatrixConcreteExample(
            matrixA: [[1, 0, 5], [0, 1, 3], [0, 0, 1]],
            matrixB: [[2], [4], [1]],
            matrixALabel: "Fixture Offset",
            matrixBLabel: "CAD (2, 4, 1)",
            note: "Homogeneous fixture offset moves CAD blueprint point (2, 4) cleanly to machine-bed coordinates (7, 7)."
        ),
        // 47. Seismic Base-Isolation Design
        MatrixConcreteExample(
            matrixA: [[1, -1], [-1, 5]],
            matrixB: [[4], [1]],
            matrixALabel: "Isolated 2-Floor",
            matrixBLabel: "Floor Sway",
            note: "Soft rubber base (k = 1) vs stiff upper floor (k = 4) absorbs sway in the bearing to shield the tower."
        ),
        // 48. Geodetic GPS Trilateration
        MatrixConcreteExample(
            matrixA: [[1, 0, 1], [0, 1, 1], [-1, 0, 1]],
            matrixB: [[3], [4], [1]],
            matrixALabel: "GPS Geometry",
            matrixBLabel: "[Δx, Δy, Δt]",
            note: "Linearized GPS design matrix maps receiver shift [3, 4] and clock bias 1 into three satellite range residuals."
        ),
        // 49. Active Noise Cancellation Filters
        MatrixConcreteExample(
            matrixA: [[4, 2, 1], [2, 4, 2], [1, 2, 4]],
            matrixB: [[2], [-1], [0]],
            matrixALabel: "Toeplitz R",
            matrixBLabel: "Filter Taps w",
            note: "Symmetric Toeplitz autocorrelation matrix evaluates R·w to tune adaptive anti-noise headphone weights."
        ),
        // 50. Opto-Mechanical Tolerance Stacks
        MatrixConcreteExample(
            matrixA: [[3, 1], [1, 2]],
            matrixB: [[2], [1]],
            matrixALabel: "Sensitivity J",
            matrixBLabel: "Micron Shifts",
            note: "Lens sensitivity Jacobian predicts how 2 μm tilt and 1 μm decenter combine into optical blur [7, 4]ᵀ."
        )
    ]

    // MARK: - Math (51–74)
    private static let math: [MatrixConcreteExample] = [
        // 51. Systems of Linear Equations
        MatrixConcreteExample(
            matrixA: [[1, 1], [2, 3]],
            matrixB: [[3], [2]],
            matrixALabel: "System A",
            matrixBLabel: "Solution [x, y]",
            note: "Verifies solution x = 3, y = 2 simultaneously across both equations: 1(3)+1(2) = 5 and 2(3)+3(2) = 12."
        ),
        // 52. 2D & 3D Geometric Rotations
        MatrixConcreteExample(
            matrixA: [[1, -1], [1, 1]],
            matrixB: [[1, -1], [1, 1]],
            matrixALabel: "45° Rot (×√2)",
            matrixBLabel: "45° Rot (×√2)",
            note: "Scaled 45° rotation matrix multiplied by itself composes into a pure 90° rotation [[0, −2], [2, 0]]."
        ),
        // 53. Reflections, Shears & Scaling
        MatrixConcreteExample(
            matrixA: [[1, 2], [0, 1]],
            matrixB: [[0, 1], [1, 1]],
            matrixALabel: "Horizontal Shear",
            matrixBLabel: "Top Corners",
            note: "Horizontal shear slants unit-square points (0, 1) and (1, 1) rightward to (2, 1) and (3, 1) with det = 1."
        ),
        // 54. Markov Chain Transitions
        MatrixConcreteExample(
            matrixA: [[8, 2], [5, 5]],
            matrixB: [[8, 2], [5, 5]],
            matrixALabel: "Weather P (×10)",
            matrixBLabel: "2nd Day P (×10)",
            note: "80% sunny / 50% rainy Markov weather grid (×10) squared gives exact 2-day odds: 74% sunny, 26% rainy."
        ),
        // 55. Eigenvalues & Eigenvectors
        MatrixConcreteExample(
            matrixA: [[4, 1], [2, 3]],
            matrixB: [[1, 1], [1, -2]],
            matrixALabel: "Operator A",
            matrixBLabel: "Eigenvectors",
            note: "Scales [1, 1]ᵀ by λ₁ = 5 to [5, 5]ᵀ and [1, −2]ᵀ by λ₂ = 2 to [2, −4]ᵀ—neither direction rotates!"
        ),
        // 56. Principal Component Analysis (PCA)
        MatrixConcreteExample(
            matrixA: [[5, 3], [3, 5]],
            matrixB: [[1, 1], [1, -1]],
            matrixALabel: "Covariance Σ",
            matrixBLabel: "Principal Axes",
            note: "Projects covariance along principal axes: PC1 [1, 1]ᵀ captures variance λ = 8 while PC2 captures λ = 2."
        ),
        // 57. Least-Squares Curve Fitting
        MatrixConcreteExample(
            matrixA: [[3, 6], [6, 14]],
            matrixB: [[1], [2]],
            matrixALabel: "Normal AᵀA",
            matrixBLabel: "Line [b, m]",
            note: "Normal-equation matrix AᵀA for x = 1, 2, 3 maps fitted line y = 1 + 2x to observed moments [15, 34]ᵀ."
        ),
        // 58. Graph Adjacency Matrices
        MatrixConcreteExample(
            matrixA: [[0, 1, 1], [1, 0, 1], [1, 1, 0]],
            matrixB: [[0, 1, 1], [1, 0, 1], [1, 1, 0]],
            matrixALabel: "Graph A",
            matrixBLabel: "Graph A",
            note: "Squaring the 3-node triangle adjacency matrix counts exact 2-step walks between every pair of vertices."
        ),
        // 59. Graph Laplacian & Spectral Clustering
        MatrixConcreteExample(
            matrixA: [[1, -1, 0], [-1, 2, -1], [0, -1, 1]],
            matrixB: [[1], [0], [-1]],
            matrixALabel: "Laplacian L",
            matrixBLabel: "Fiedler Vector",
            note: "Path-graph Laplacian scales the Fiedler eigenvector [1, 0, −1]ᵀ by λ₂ = 1, cleanly splitting the ends."
        ),
        // 60. Fast Fibonacci via Matrix Powers
        MatrixConcreteExample(
            matrixA: [[1, 1], [1, 0]],
            matrixB: [[5], [3]],
            matrixALabel: "Fibonacci Q",
            matrixBLabel: "Pair [F₅, F₄]",
            note: "Classic [[1, 1], [1, 0]] advances Fibonacci pair [5, 3]ᵀ straight to [8, 5]ᵀ in one multiply."
        ),
        // 61. Game Theory Payoff Matrices
        MatrixConcreteExample(
            matrixA: [[3, 0], [5, 1]],
            matrixB: [[1], [1]],
            matrixALabel: "Payoff Matrix",
            matrixBLabel: "Opponent Mix",
            note: "Prisoner's Dilemma payoff grid totals Cooperate (3) vs Defect (6) across both opponent strategies."
        ),
        // 62. Linear Differential Equations
        MatrixConcreteExample(
            matrixA: [[0, 1], [-2, -3]],
            matrixB: [[1], [2]],
            matrixALabel: "ODE Matrix A",
            matrixBLabel: "State [x, ẋ]",
            note: "Damped-oscillator matrix computes instantaneous derivative [ẋ, ẍ]ᵀ = [2, −8]ᵀ from position and speed."
        ),
        // 63. Jacobian Local Linearization
        MatrixConcreteExample(
            matrixA: [[4, 1], [1, 2]],
            matrixB: [[1], [2]],
            matrixALabel: "Jacobian at (2,1)",
            matrixBLabel: "Step [Δx, Δy]",
            note: "Local Jacobian of (x²+y, x+y²) at (2, 1) approximates output change [6, 5]ᵀ for step [1, 2]ᵀ."
        ),
        // 64. Hessian Curvature Tests
        MatrixConcreteExample(
            matrixA: [[4, 1], [1, 3]],
            matrixB: [[1], [1]],
            matrixALabel: "Hessian H",
            matrixBLabel: "Direction d",
            note: "Positive-definite Hessian (det = 11 > 0, trace = 7 > 0) confirms upward bowl curvature at a local minimum."
        ),
        // 65. Quadratic Forms & Conic Sections
        MatrixConcreteExample(
            matrixA: [[3, 1], [1, 2]],
            matrixB: [[2], [1]],
            matrixALabel: "Conic Matrix A",
            matrixBLabel: "Point (2, 1)",
            note: "Symmetric conic matrix represents 3x² + 2xy + 2y²; positive determinant (5) proves the curve is an ellipse."
        ),
        // 66. Hill Cipher Polygraphic Encryption
        MatrixConcreteExample(
            matrixA: [[3, 3], [2, 5]],
            matrixB: [[7], [8]],
            matrixALabel: "Hill Key K",
            matrixBLabel: "\"HI\" [7, 8]",
            note: "Invertible Hill key (det = 9) encrypts \"HI\" [7, 8]ᵀ into [45, 54]ᵀ, which reduces mod 26 to \"TC\"."
        ),
        // 67. Singular Value Decomposition (SVD)
        MatrixConcreteExample(
            matrixA: [[3, 0], [0, 1]],
            matrixB: [[0, 1], [1, 0]],
            matrixALabel: "Scale Σ",
            matrixBLabel: "Reflect y=x (Vᵀ)",
            note: "Reflects coordinates across y = x via Vᵀ, then stretches by singular values σ₁ = 3 and σ₂ = 1."
        ),
        // 68. Change-of-Basis Coordinates
        MatrixConcreteExample(
            matrixA: [[2, 1], [1, 2]],
            matrixB: [[3], [1]],
            matrixALabel: "Basis Matrix P",
            matrixBLabel: "Skew Coords",
            note: "Translates coordinates [3, 1]ᵀ from a slanted street basis into standard north-east coordinates [7, 5]ᵀ."
        ),
        // 69. Determinants & Signed Volumes
        MatrixConcreteExample(
            matrixA: [[3, 1], [0, 2]],
            matrixB: [[1, 0], [0, 1]],
            matrixALabel: "Scale & Shear",
            matrixBLabel: "Unit Square",
            note: "Upper-triangular map stretches the unit square into a parallelogram with exact area det(A) = 3 × 2 = 6."
        ),
        // 70. Vandermonde Polynomial Interpolation
        MatrixConcreteExample(
            matrixA: [[1, 0, 0], [1, 1, 1], [1, 2, 4]],
            matrixB: [[1], [2], [1]],
            matrixALabel: "Vandermonde V",
            matrixBLabel: "1 + 2x + x²",
            note: "Evaluates polynomial 1 + 2x + x² at x = 0, 1, 2 simultaneously to produce exact heights [1, 4, 9]ᵀ."
        ),
        // 71. Simplex Linear Programming
        MatrixConcreteExample(
            matrixA: [[2, 1], [1, 3]],
            matrixB: [[3], [2]],
            matrixALabel: "Constraints A",
            matrixBLabel: "Batch [3, 2]",
            note: "Tests lemonade & cookie batch [3, 2]ᵀ against lemon and sugar limits, consuming [8, 9]ᵀ resource units."
        ),
        // 72. Projective Homographies
        MatrixConcreteExample(
            matrixA: [[2, 0, 1], [0, 2, 1], [0, 0, 1]],
            matrixB: [[3], [4], [1]],
            matrixALabel: "Homography H",
            matrixBLabel: "Corner (3,4,1)",
            note: "Projective 3×3 map scales 2× and translates (1, 1), warping document corner (3, 4, 1) to (7, 9, 1)."
        ),
        // 73. Covariance & Portfolio Risk
        MatrixConcreteExample(
            matrixA: [[4, -2], [-2, 4]],
            matrixB: [[1], [1]],
            matrixALabel: "Covariance Σ",
            matrixBLabel: "Weights [1, 1]",
            note: "Negatively correlated umbrellas & sunglasses (−2 covariance) offset swings, cutting risk product to [2, 2]ᵀ."
        ),
        // 74. Finite-Difference PDE Stencils
        MatrixConcreteExample(
            matrixA: [[-2, 1, 0], [1, -2, 1], [0, 1, -2]],
            matrixB: [[1], [4], [1]],
            matrixALabel: "1D Laplacian",
            matrixBLabel: "Wave Heights",
            note: "Classic [1, −2, 1] finite-difference stencil measures discrete curvature [2, −6, 2]ᵀ across three wave points."
        )
    ]

    // MARK: - Computing (75–99)
    private static let computing: [MatrixConcreteExample] = [
        // 75. 3D Graphics MVP Pipeline
        MatrixConcreteExample(
            matrixA: [[2, 0, 3], [0, 2, -1], [0, 0, 1]],
            matrixB: [[4], [5], [1]],
            matrixALabel: "MVP Transform",
            matrixBLabel: "Vertex (4,5,1)",
            note: "GPU transform scales a mesh vertex (4, 5) by 2× and translates it to screen coordinates (11, 9)."
        ),
        // 76. Neural Network Dense Layers
        MatrixConcreteExample(
            matrixA: [[2, -1, 1], [1, 2, 0], [-1, 1, 2]],
            matrixB: [[3], [2], [1]],
            matrixALabel: "Weights W",
            matrixBLabel: "Features x",
            note: "Three dense neurons weigh input features [3, 2, 1]ᵀ simultaneously to compute activations [5, 7, 1]ᵀ."
        ),
        // 77. Transformer Self-Attention
        MatrixConcreteExample(
            matrixA: [[6, 3, 1], [2, 7, 1], [1, 2, 7]],
            matrixB: [[10, 0], [0, 10], [5, 5]],
            matrixALabel: "Attention (×10)",
            matrixBLabel: "Values V",
            note: "Row-normalized attention scores (×10) blend three token value vectors into context-aware outputs."
        ),
        // 78. Image Convolution Kernels
        MatrixConcreteExample(
            matrixA: [[-1, 0, 1], [-2, 0, 2], [-1, 0, 1]],
            matrixB: [[1, 1, 1], [2, 2, 2], [5, 5, 5]],
            matrixALabel: "Sobel Kernel",
            matrixBLabel: "Edge Patch",
            note: "Sobel edge kernel responds strongly ([4, 8, 4]) across a dark-to-bright brightness step from 1 to 5."
        ),
        // 79. Google PageRank Web Authority
        MatrixConcreteExample(
            matrixA: [[0, 3, 6], [3, 0, 0], [3, 3, 0]],
            matrixB: [[2], [2], [2]],
            matrixALabel: "Web Links (×6)",
            matrixBLabel: "Page Ranks",
            note: "Column-stochastic 3-site link matrix (×6) concentrates random-surfer authority onto hub Page 1 (18 vs 6, 12)."
        ),
        // 80. Collaborative Filtering Recommendations
        MatrixConcreteExample(
            matrixA: [[4, 1], [1, 4]],
            matrixB: [[3, 0, 2], [0, 3, 2]],
            matrixALabel: "User Tastes U",
            matrixBLabel: "Movie Genres Vᵀ",
            note: "Multiplies 2 users' Sci-Fi/Comedy tastes by 3 movies' genre profiles to predict every user-movie rating."
        ),
        // 81. JPEG & Video DCT Compression
        MatrixConcreteExample(
            matrixA: [[1, 1], [1, -1]],
            matrixB: [[8], [6]],
            matrixALabel: "2-Pt DCT (×√2)",
            matrixBLabel: "Pixels [8, 6]",
            note: "2-point DCT separates pixels [8, 6]ᵀ into strong average brightness (14) and tiny detail difference (2)."
        ),
        // 82. SVD Image Compression
        MatrixConcreteExample(
            matrixA: [[3, 0, 0], [0, 1, 0], [0, 0, 0]],
            matrixB: [[4, 2, 1], [2, 1, 0], [1, 0, 1]],
            matrixALabel: "Truncated Σ_k",
            matrixBLabel: "Image Patch",
            note: "Zeroing the smallest singular value (σ₃ = 0) drops fine noise row 3 while preserving dominant image strokes."
        ),
        // 83. Skeletal Character Skinning
        MatrixConcreteExample(
            matrixA: [[1, 1, 2], [0, 1, 1], [0, 0, 1]],
            matrixB: [[2], [3], [1]],
            matrixALabel: "Blended Bone",
            matrixBLabel: "Sleeve Vertex",
            note: "Blended elbow-shoulder bone matrix smoothly bends and translates sleeve vertex (2, 3) to (7, 4)."
        ),
        // 84. Camera Calibration Intrinsics
        MatrixConcreteExample(
            matrixA: [[5, 0, 4], [0, 5, 3], [0, 0, 1]],
            matrixB: [[2], [1], [1]],
            matrixALabel: "Intrinsics K",
            matrixBLabel: "3D Ray (2,1,1)",
            note: "Camera matrix K with focal length f = 5 and center (4, 3) projects 3D ray (2, 1, 1) onto pixel (14, 8)."
        ),
        // 85. Color Space Conversion (RGB ↔ YCbCr)
        MatrixConcreteExample(
            matrixA: [[3, 6, 1], [-2, -3, 5], [5, -4, -1]],
            matrixB: [[10], [10], [10]],
            matrixALabel: "RGB→YCbCr (×10)",
            matrixBLabel: "White RGB",
            note: "Color matrix (×10) maps pure white [10, 10, 10]ᵀ to max luminance Y = 100 and zero chroma Cb = Cr = 0."
        ),
        // 86. Reed–Solomon Error Correction
        MatrixConcreteExample(
            matrixA: [[1, 0, 0], [0, 1, 0], [1, 1, 1]],
            matrixB: [[4], [7], [2]],
            matrixALabel: "Parity Generator",
            matrixBLabel: "Data [4, 7, 2]",
            note: "Systematic encoder keeps message symbols intact while row 3 generates a checksum parity symbol (13)."
        ),
        // 87. AES MixColumns Cipher Step
        MatrixConcreteExample(
            matrixA: [[2, 3], [1, 2]],
            matrixB: [[5], [7]],
            matrixALabel: "AES-Style Mixer",
            matrixBLabel: "Byte Column",
            note: "Invertible MDS-style mixer (det = 1) diffuses both input bytes into every output byte [31, 19]ᵀ."
        ),
        // 88. Fast Fourier Transform (FFT)
        MatrixConcreteExample(
            matrixA: [[1, 1], [1, -1]],
            matrixB: [[6], [2]],
            matrixALabel: "DFT-2 Butterfly",
            matrixBLabel: "Audio [6, 2]",
            note: "Core 2-point FFT butterfly decomposes audio samples [6, 2]ᵀ into DC energy (8) and high-frequency energy (4)."
        ),
        // 89. Rigid-Body Physics Constraints
        MatrixConcreteExample(
            matrixA: [[2, 1], [1, 2]],
            matrixB: [[3], [1]],
            matrixALabel: "Contact J·M⁻¹·Jᵀ",
            matrixBLabel: "Impulses λ",
            note: "Coupled contact compliance matrix turns impulses [3, 1]ᵀ on stacked boxes into separating velocities [7, 5]ᵀ."
        ),
        // 90. Document TF–IDF & Latent Semantics
        MatrixConcreteExample(
            matrixA: [[5, 0, 4], [0, 6, 1], [4, 1, 5]],
            matrixB: [[1], [0], [1]],
            matrixALabel: "Term × Doc",
            matrixBLabel: "Space Query",
            note: "Term-document grid scores a Space query [1, 0, 1]ᵀ high on matching docs 1 & 3 and low on unrelated doc 2."
        ),
        // 91. Simultaneous Localization & Mapping
        MatrixConcreteExample(
            matrixA: [[2, -1, 0], [-1, 2, -1], [0, -1, 2]],
            matrixB: [[2], [1], [2]],
            matrixALabel: "Pose Graph H",
            matrixBLabel: "Pose Offsets",
            note: "Sparse pose-graph information matrix links consecutive keyframes to eliminate robot map drift."
        ),
        // 92. Lattice-Based Post-Quantum Crypto
        MatrixConcreteExample(
            matrixA: [[4, 1, 3], [2, 5, 1], [1, 2, 6]],
            matrixB: [[2], [1], [3]],
            matrixALabel: "Public Lattice A",
            matrixBLabel: "Secret Key s",
            note: "Public lattice matrix A hides short secret key s = [2, 1, 3]ᵀ inside product [18, 12, 22]ᵀ before noise is added."
        ),
        // 93. Ray Tracing Normal Transforms
        MatrixConcreteExample(
            matrixA: [[1, 0, 0], [0, 2, 0], [0, 0, 1]],
            matrixB: [[1], [1], [0]],
            matrixALabel: "(M⁻¹)ᵀ Normal",
            matrixBLabel: "Local Normal",
            note: "After squishing a sphere to half-height in Y, (M⁻¹)ᵀ doubles ny so lighting normals stay perpendicular."
        ),
        // 94. Confusion Matrices for Model Eval
        MatrixConcreteExample(
            matrixA: [[9, 1, 0], [1, 8, 2], [0, 2, 7]],
            matrixB: [[1], [1], [1]],
            matrixALabel: "Cat/Dog/Fox",
            matrixBLabel: "Class Totals",
            note: "Diagonal hits (9, 8, 7) show strong accuracy while off-diagonals expose 2 Dog↔Fox confusions; row sums give totals."
        ),
        // 95. Dynamic Programming & Min-Plus Paths
        MatrixConcreteExample(
            matrixA: [[0, 2, 5], [2, 0, 1], [5, 1, 0]],
            matrixB: [[1], [2], [1]],
            matrixALabel: "City Road Costs",
            matrixBLabel: "Route Weights",
            note: "Symmetric 3-city road-time grid (0 on diagonal) combines weighted route distances across every city pair."
        ),
        // 96. 2D UI Layer Transforms (Core Animation)
        MatrixConcreteExample(
            matrixA: [[2, 0, 10], [0, 2, 5], [0, 0, 1]],
            matrixB: [[3], [4], [1]],
            matrixALabel: "CGAffineTransform",
            matrixBLabel: "Button Corner",
            note: "Scales a SwiftUI button 2× and translates it (+10, +5), moving corner (3, 4) smoothly to (16, 13)."
        ),
        // 97. Word Embeddings & Vector Search
        MatrixConcreteExample(
            matrixA: [[4, 3, 0], [4, 2, 0], [0, 0, 5]],
            matrixB: [[4], [3], [0]],
            matrixALabel: "Word Vectors",
            matrixBLabel: "Query \"Puppy\"",
            note: "Dot products score \"Puppy\" (25) and \"Kitten\" (22) right next door while unrelated \"Airplane\" scores 0."
        ),
        // 98. Panorama & Document Perspective Warp
        MatrixConcreteExample(
            matrixA: [[1, 1, 0], [0, 1, 0], [0, 0, 1]],
            matrixB: [[4], [2], [1]],
            matrixALabel: "Tilt-Align Warp",
            matrixBLabel: "Photo Pixel",
            note: "3×3 panorama shear-alignment warp straightens a tilted sky pixel (4, 2, 1) onto stitched coordinate (6, 2, 1)."
        ),
        // 99. Quantum Circuit Simulators
        MatrixConcreteExample(
            matrixA: [[0, 1], [1, 0]],
            matrixB: [[1, 1], [1, -1]],
            matrixALabel: "Bit-Flip Gate",
            matrixBLabel: "Bell Basis",
            note: "Classical simulation of a bit-flip gate swaps superposition basis rows while preserving orthogonality."
        )
    ]
}
