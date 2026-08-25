# 🤖 OpenManipulator-X Robot Using MATLAB GUIDE

<p align="center">
  <b>Robotics Course Project – EE3065</b>
</p>

<p align="center">
  <i>Modeling, Kinematics, Workspace Analysis and Trajectory Planning of OpenMANIPULATOR-X using MATLAB GUIDE</i>
</p>

---

## 📌 Project Overview

This project focuses on the modeling and analysis of the **OpenMANIPULATOR-X robotic arm** using **MATLAB** and **MATLAB GUIDE**.

A graphical user interface (GUI) was developed to allow users to enter joint variables, visualize the robot configuration, calculate the end-effector position and orientation, solve inverse kinematics, analyze the workspace, and perform trajectory planning.

The project was completed as a major assignment for the **Robotics Engineering course (EE3065)** at Ho Chi Minh City University of Technology (HCMUT).

---

## 🎯 Objectives

The main objectives of this project are:

* Study the structure and parameters of the OpenMANIPULATOR-X robot.
* Establish the Denavit–Hartenberg (DH) parameters.
* Derive the robot's homogeneous transformation matrices.
* Implement **Forward Kinematics (FK)**.
* Calculate the end-effector position and RPY orientation.
* Implement **Inverse Kinematics (IK)** using an algebraic closed-form approach.
* Analyze the robot workspace.
* Implement trajectory planning.
* Develop a MATLAB GUIDE-based graphical interface.
* Visualize the robot configuration and motion in 3D.

---

## 🦾 OpenMANIPULATOR-X

The OpenMANIPULATOR-X is a 4-DOF robotic manipulator.

The robot model used in this project consists of four joint variables:

```text
θ₁, θ₂, θ₃, θ₄
```

The main geometric parameters used in the kinematic model are:

| Parameter |   Value |
| --------- | ------: |
| d₁        | 0.077 m |
| a₂        | 0.128 m |
| a'        | 0.024 m |
| a₃        | 0.124 m |
| a₄        | 0.126 m |

These parameters are used throughout the forward and inverse kinematic calculations.

---

## 📐 1. Forward Kinematics

The forward kinematics model is established using the **Denavit–Hartenberg convention**.

The homogeneous transformation matrix from the robot base frame to the end-effector frame is calculated as:

```text
⁰T₄ = ⁰A₁ · ¹A₂ · ²A' · ʾA₃ · ³A₄
```

The resulting transformation matrix provides:

* End-effector position:

```text
p = [px  py  pz]ᵀ
```

* End-effector orientation:

```text
R = [n  s  a]
```

The MATLAB implementation calculates the transformation matrices and extracts the position and orientation of the end effector.

---

## 🔄 2. End-Effector Position and RPY Orientation

From the homogeneous transformation matrix, the project calculates:

```text
px
py
pz
```

and the corresponding:

```text
Roll
Pitch
Yaw
```

The calculated values are displayed directly on the MATLAB GUI.

---

## 🖥️ 3. MATLAB GUIDE Interface

A graphical interface was developed using **MATLAB GUIDE**.

The GUI allows the user to:

* Enter joint angles.
* Execute forward kinematics.
* Display end-effector position.
* Display Roll, Pitch and Yaw.
* Visualize the OpenMANIPULATOR-X configuration.
* Execute inverse kinematics.
* Display trajectory planning results.

### GUI Preview

Place your GUI screenshot here:

```text
Images/GUI.png
```

Example:

![MATLAB GUIDE GUI](Images/GUI.png)

---

## 🔁 4. Inverse Kinematics

The project implements inverse kinematics using an **algebraic closed-form solution**.

Given the desired end-effector position:

```text
(px, py, pz)
```

and the end-effector inclination:

```text
φ = θ₂ + θ₃ + θ₄
```

the joint angles are calculated from the inverse kinematic equations.

The calculation includes:

### Joint 1

```text
θ₁ = atan2(py, px)
```

### Joint 2 and Joint 3

The equations are transformed into a quadratic equation using:

```text
t = tan(θ₂ / 2)
```

This results in two possible solutions corresponding to different robot configurations.

### Joint 4

The final joint angle is obtained from:

```text
θ₄ = φ - θ₂ - θ₃
```

The project considers the two possible configurations:

* **Elbow-up**
* **Elbow-down**

---

## 🌐 5. Workspace Analysis

The robot workspace is analyzed based on the geometric parameters of the manipulator.

The maximum radial reach is:

```text
Rmax = a₂ + a₃ + a₄
```

The minimum radial boundary is:

```text
Rmin = |a₂ - a₃ - a₄|
```

The maximum vertical height is:

```text
Zmax = d₁ + a₂ + a₃ + a₄
```

The workspace is visualized in MATLAB to illustrate the reachable region of the end effector.

---

## 📈 6. Trajectory Planning

Trajectory planning is implemented to generate smooth motion for the robot joints.

The project uses a motion profile consisting of:

```text
Acceleration → Constant Velocity → Deceleration
```

The trajectory is described using:

* Position
* Velocity
* Acceleration

The generated trajectory is synchronized for the four robot joints and visualized together with the robot motion.

---

## 📊 7. Results

The final MATLAB application provides:

* 3D visualization of the OpenMANIPULATOR-X.
* Forward kinematics calculation.
* End-effector position calculation.
* Roll, Pitch and Yaw calculation.
* Inverse kinematics calculation.
* Elbow-up / elbow-down configurations.
* Workspace visualization.
* Joint trajectory generation.
* Position, velocity and acceleration plots.

### Final Result

The final result combines the MATLAB GUI, robot visualization, trajectory plots and workspace representation.

![Final Result](Images/Final_Result.png)

---

## 🛠️ Technologies

| Technology          | Purpose                               |
| ------------------- | ------------------------------------- |
| MATLAB              | Mathematical modeling and computation |
| MATLAB GUIDE        | Graphical user interface              |
| Denavit–Hartenberg  | Robot kinematic modeling              |
| Forward Kinematics  | End-effector pose calculation         |
| Inverse Kinematics  | Joint angle calculation               |
| 3D Visualization    | Robot visualization                   |
| Trajectory Planning | Joint motion generation               |
| Git / GitHub        | Source-code management                |

---

## 📁 Project Structure

```text
OpenManipulator-X-MATLAB-GUIDE/
│
├── README.md
│
├── MATLAB/
│   ├── GUI/
│   ├── Kinematics/
│   ├── Trajectory/
│   └── Functions/
│
├── Images/
│   ├── GUI.png
│   └── Final_Result.png
│
├── Report/
│   └── EE3065_Report.pdf
│
└── Demo/
```

> Update the folder structure above to match the actual files in this repository.

---

## ▶️ How to Run

### 1. Clone the repository

```bash
git clone https://github.com/truongtuanantiengiang-ops/OpenManipulator-X-MATLAB-GUIDE.git
```

### 2. Open MATLAB

Open the project folder in MATLAB.

### 3. Open the GUI

Run the main MATLAB GUIDE `.m` file.

For example:

```matlab
guide
```

or run the project's main GUI function:

```matlab
Main_GUI
```

> Replace `Main_GUI` with the actual name of the main `.m` file in the repository.

### 4. Enter joint parameters

Enter the desired joint angles:

```text
θ₁
θ₂
θ₃
θ₄
```

and execute the corresponding function from the GUI.

---

## 📚 Project Report

The complete course report covers:

1. OpenMANIPULATOR-X
2. Forward Kinematics
3. MATLAB GUI Design
4. Inverse Kinematics
5. Workspace Analysis
6. Trajectory Planning
7. Simulation Results

The report contains the DH model, transformation matrices, MATLAB implementation, inverse kinematics derivation, workspace calculation and trajectory planning results.

---

## 👨‍💻 Author

**Trương Tuấn An**

Control Engineering and Automation
Ho Chi Minh City University of Technology (HCMUT)

**Course:** Robotics Engineering – EE3065

**Project:** OpenMANIPULATOR-X Robot Using MATLAB GUIDE

---

## ⭐ Acknowledgement

This project was developed as part of the **Robotics Engineering (EE3065)** course at Ho Chi Minh City University of Technology.

**Instructor:** TS. Nguyễn Hoàng Giáp
