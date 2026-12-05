import 'projects.dart' show ProjectData;

const featuredProjects = [
  ProjectData(
    title: 'Autonomous TurtleBot inventory patrol',
    description:
        'A TurtleBot follows shelf waypoints with Nav2 and uses a trained YOLO11 '
        'model to check stock. The ROS 2 coursework separates navigation, '
        'perception and mission logic, with an incident log and photo evidence.',
    url: 'https://github.com/Alvarosudo/RobotsMoviles',
    tags: ['ROS 2', 'Nav2', 'YOLO11', 'Python'],
  ),
  ProjectData(
    title: '3-DoF robotic arm',
    description:
        'A physical arm with stepper motors, limit switches and a servo gripper. '
        'The MegaPi firmware handles motion and homing, while a Python station '
        'provides joint and Cartesian control with a live 3D model.',
    url: 'https://github.com/Alvarosudo/Robotic_Arm_GR',
    tags: ['C++', 'Python', 'MegaPi', 'Inverse kinematics'],
    image: 'assets/project_images/robot-arm-kinematics.jpg',
  ),
  ProjectData(
    title: 'ABB IRB120 sorting cell',
    description:
        'A RobotStudio cell sorts three package sizes across six conveyors. '
        'RAPID controls the arm, while virtual photoelectric sensors and a custom '
        'dual-face suction gripper handle classification and pick-and-place.',
    url: 'https://github.com/Alvarosudo/Pick-Place-Simulation-with-ABB-IRB120',
    tags: ['RobotStudio', 'RAPID', 'Industrial automation', 'Inventor'],
    image: 'assets/project_images/abb-sorting-cell.png',
  ),
  ProjectData(
    title: '3D object recognition from point clouds',
    description:
        'A Python perception pipeline matches object models to 3D scenes. '
        'It computes FPFH features, estimates an initial alignment with RANSAC '
        'and refines the pose with point-to-plane ICP.',
    url: 'https://github.com/Alvarosudo/SistemasPercepcion_Practica2',
    tags: ['Python', 'Open3D', 'Point clouds', 'Pose estimation'],
  ),
  ProjectData(
    title: 'Haptic teleoperation of a Kinova Gen3',
    description:
        'University lab project that connects a PHANTOM Omni to a simulated '
        'Kinova Gen3. The interface maps stylus motion to Cartesian commands, '
        'controls the gripper and lets the operator compare command and feedback delays.',
    url: '',
    tags: ['ROS 2', 'Gazebo', 'Python', 'Haptics'],
  ),
  ProjectData(
    title: 'Local vision pipeline for footwear',
    description:
        'Work in progress. The current pipeline checks that five photos show '
        'the same product, extracts colours and uses a local vision model to '
        'produce validated JSON with per-attribute confidence scores.',
    url: 'https://github.com/Alvarosudo/footwear-ai-pipeline',
    tags: ['Python', 'Computer vision', 'Ollama', 'Testing'],
  ),
];
