# 🚦 Smart Traffic Control System using MATLAB and Computer Vision

## 📌 Overview

The **Smart Traffic Control System** is a MATLAB-based project that uses **computer vision and image processing techniques** to analyze traffic conditions in real time using a webcam.

The system captures frames from a camera, detects vehicles using image processing algorithms, classifies them into lanes, and calculates the number of vehicles in each lane. Based on the traffic density, the system dynamically suggests the **optimal green signal timing** for traffic management.

This project demonstrates how **intelligent traffic monitoring systems** can improve traditional traffic control methods used in cities.

---

## ❗ Problem Statement

Traditional traffic signal systems operate with **fixed timing**, regardless of the traffic density in different lanes. This leads to:

* Traffic congestion
* Increased waiting time
* Inefficient traffic flow
* Fuel wastage and pollution

To solve this problem, a **smart traffic monitoring system** can analyze real-time traffic data and adjust signal timing dynamically.

---

## 🎯 Objective

The main objective of this project is to design a **camera-based intelligent traffic monitoring system** that:

* Detects vehicles from live camera feed
* Counts vehicles in different lanes
* Analyzes traffic density
* Suggests dynamic traffic signal timing

---

## ⚙️ Technologies Used

* **MATLAB**
* **Image Processing Toolbox**
* **Computer Vision Techniques**
* **Webcam Support Package**

---

## 🧠 System Workflow

Camera Input
↓
Frame Capture
↓
Grayscale Conversion
↓
Edge Detection
↓
Morphological Processing
↓
Vehicle Detection
↓
Lane Classification
↓
Vehicle Counting
↓
Traffic Signal Timing Decision

---

## 🔍 Algorithm

1. Capture real-time video frames using a webcam.
2. Convert the frame into a grayscale image for easier processing.
3. Apply **edge detection** to highlight object boundaries.
4. Use **morphological operations** to improve detected object regions.
5. Detect connected components representing possible vehicles.
6. Filter objects based on **area size** to remove noise.
7. Determine which **lane** each detected vehicle belongs to using centroid coordinates.
8. Count vehicles in each lane.
9. Calculate traffic density and determine **green signal time**.

---

## 📸 Example Output

Below is a sample output showing vehicle detection, lane division, and traffic analysis.

<img width="1536" height="1024" alt="trafficdetection" src="https://github.com/user-attachments/assets/5cf0a0d8-ac65-4118-b51f-92793763171e" />


The system displays:

* Bounding boxes around detected vehicles
* Lane boundaries
* Vehicle count in each lane
* Suggested green signal timing

Example result:

Lane1: 3 | Lane2: 5 | Lane3: 2
Green Signal Time: 40 seconds

---

## 📁 Project Structure

```
traffic_signal_generator
│
├── traffic_camera.m
└── trafficdetection.png
```

* **traffic_camera.m** → MATLAB source code for vehicle detection and traffic analysis
* **trafficdetection.png** → Screenshot showing system output

---

## 🚀 Applications

This system can be used in:

* Smart city traffic management
* Intelligent transportation systems
* Traffic monitoring systems
* Adaptive traffic signal control

---

## 🔮 Future Improvements

This project can be improved by adding:

* Deep learning-based vehicle detection (YOLO)
* Vehicle tracking across frames
* Traffic density analytics dashboard
* MATLAB GUI for visualization
* IoT-based automated traffic lights

---

* Computer Vision
* Software Development
