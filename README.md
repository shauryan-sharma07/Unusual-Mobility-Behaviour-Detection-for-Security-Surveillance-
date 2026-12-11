# Unusual Mobility Behaviour Detection for Security Surveillance Using Unsupervised Learning

[![Python 3.12](https://img.shields.io/badge/Python-3.12-blue.svg)](https://www.python.org/)
[![FastAPI](https://img.shields.io/badge/Backend-FastAPI-009688.svg)](https://fastapi.tiangolo.com/)
[![Scikit-Learn](https://img.shields.io/badge/ML-Scikit--Learn-F7931E.svg)](https://scikit-learn.org/)
[![OpenCV](https://img.shields.io/badge/Computer%20Vision-OpenCV%20%7C%20YOLOv8-5C3EE8.svg)](https://opencv.org/)
[![React](https://img.shields.io/badge/Frontend-React%20%7C%20Tailwind-61DAFB.svg)](https://react.dev/)

An academic machine learning surveillance system built specifically for an **Unsupervised Learning** subject curriculum. The system analyzes human mobility trajectories from CCTV surveillance footage, extracts 12 numerical kinematic features, discovers recurring movement patterns, and isolates abnormal mobility behaviors (such as loitering, running/fleeing, erratic wandering, and perimeter casing) **without requiring pre-labeled training data**.

---

## 1. System Architecture

```
[ CCTV Video / Webcam / RTSP Stream ]
                 │
                 ▼
[ Person Detection & Tracking Engine ]
    ├─ YOLOv8 / OpenCV HOG People Detector
    ├─ ByteTrack Multi-Object Association
    └─ Centroid Moving-Average Smoothing
                 │
                 ▼
[ 12 Kinematic Movement Features Extractor ]
    ├─ Kinematics: Speeds, Acceleration, Heading, Turning Frequency
    └─ Morphology: Displacement, Duration, Loitering Time, Straightness, Consistency
                 │
                 ▼
[ Preprocessing & Z-Score Standardization (StandardScaler) ]
                 │
 ┌───────────────┼──────────────────────────────┐
 ▼               ▼                              ▼
[ K-Means ]     [ DBSCAN ]             [ Isolation Forest ]
├─ Elbow Method  ├─ Density Corridors    ├─ Partition Depth Outliers
├─ Silhouette    └─ Noise Points (-1)    ├─ Anomaly Scoring [0, 1]
└─ Common Flow                           └─ Severity Ranking
 │               │                              │
 └───────────────┼──────────────────────────────┘
                 ▼
    [ Combined Consensus Ensemble ]
    ├─ DBSCAN Noise ∩ Isolation Forest Anomaly
    └─ Multi-Model Voting Rules (Consensus vs Sensitive)
                 │
                 ▼
    [ PCA 2D Feature Subspace Projection ]
    ├─ Orthogonal Eigenvector Decomposition
    └─ Explained Variance Ratio & Loadings
                 │
                 ▼
    [ Interactive Surveillance Dashboard & PDF Reports ]
    ├─ Dark Cyber Security UI (React 18 + Tailwind + Chart.js)
    └─ PDF / CSV Academic Export
```

---

## 2. Unsupervised Learning Algorithms Overview

| Algorithm | Primary Purpose | Key Parameters | Academic Surveillance Interpretation |
| :--- | :--- | :--- | :--- |
| **K-Means Clustering** | Pattern Discovery | $K \in [2, 8]$, `n_init=10` | Partitions human traffic into recurring normal walking corridors, waiting zones, or transit lanes. Uses **Elbow Method** (inertia inflection) and **Silhouette Scores** for optimal $K$. |
| **DBSCAN** | Density-Based Outlier Detection | `eps=1.5`, `min_samples=3` | Discovers dense traffic corridors while identifying isolated, atypical movement patterns as **Noise Points (label -1)**. Density outliers are not automatically threats, but deviate from dense flow. |
| **Isolation Forest** | Unsupervised Anomaly Isolation | `contamination=0.10`, 100 Trees | Isolates rare records via recursive feature splits. Unusual multi-feature behaviors require fewer tree splits and are assigned normalized anomaly scores $\in [0, 1]$. |
| **PCA** | Dimensionality Reduction | 2 Principal Components | Projects high-dimensional 12-feature vectors into a 2D orthogonal plane, capturing cumulative variance and computing component feature loadings. |
| **Ensemble Combiner** | Cross-Model Concordance | Consensus (AND) / Sensitive (OR) | Compares DBSCAN noise labels with Isolation Forest predictions. Consensus flags represent high-confidence behavioral anomalies. |

---

## 3. Extracted 12 Numerical Mobility Features

Each tracked individual generates a feature vector $X \in \mathbb{R}^{12}$:

1. **`average_speed`**: Mean velocity over trajectory duration ($\Delta d / \Delta t$).
2. **`maximum_speed`**: Peak instantaneous step speed along the track.
3. **`average_acceleration`**: Mean rate of change of step velocity.
4. **`direction_of_movement`**: Net displacement bearing angle in degrees $[0, 360)^\circ$.
5. **`direction_change_frequency`**: Proportion of steps with sharp heading change ($> 35^\circ$), detecting erratic pacing.
6. **`total_displacement`**: Euclidean distance from trajectory start $(x_0, y_0)$ to end $(x_N, y_N)$.
7. **`trajectory_length`**: Total number of video frames the person was tracked.
8. **`movement_duration`**: Total duration of tracking in seconds ($t_{end} - t_{start}$).
9. **`stopping_duration`**: Cumulative time where instantaneous velocity falls below stationary threshold (indicator for **loitering**).
10. **`distance_travelled`**: Cumulative path length $\sum \sqrt{\Delta x^2 + \Delta y^2}$.
11. **`trajectory_straightness`**: Tortuosity ratio $\frac{\text{Total Displacement}}{\text{Distance Travelled}} \in [0, 1]$ (1 = straight line, 0 = wandering/circular).
12. **`movement_consistency`**: Velocity stability index $\frac{1}{1 + \sigma_{speed} / 10}$.

---

## 4. Quick Start (Windows PowerShell)

### Step 1: Open PowerShell and Navigate to Project
```powershell
cd "d:\5th sem\unusual-mobility-detection"
```

### Step 2: Install Dependencies
```powershell
python -m pip install -r backend/requirements.txt
```

### Step 3: Run the Automated Unit Test Suite
Verify that all 17 automated tests for features, K-Means, DBSCAN, Isolation Forest, PCA, and APIs pass:
```powershell
python -u tests/run_tests.py
```

### Step 4: Start the Surveillance Application
```powershell
python -m uvicorn backend.app.main:app --host 127.0.0.1 --port 8000 --reload
```

### Step 5: Open in Your Web Browser
Open your browser and navigate to:
```
http://127.0.0.1:8000
```

---

## 5. Web Application Features

1. **Surveillance Dashboard**:
   - 6 High-level metric telemetry cards (Videos, Trajectories, K-Means Clusters, DBSCAN Noise, Isolation Forest Anomalies, Consensus Anomalies).
   - Real-time algorithm comparison bar chart.
   - Live Security Alert Feed diagnosing detected anomalies (Loitering, Fast Fleeing, Erratic Wandering).

2. **Video Analysis Studio**:
   - Upload MP4, AVI, MOV, or MKV surveillance videos.
   - **1-Click "Generate Demo CCTV Video"** button for instant demonstration.
   - Video player with bounding boxes, tracking IDs, and trailing trajectory overlays.
   - Live multi-stage pipeline progress indicator.
   - One-click CSV export of trajectory dataset.

3. **Unsupervised ML Lab**:
   - **K-Means tab**: Interactive K slider, Elbow Curve (Inertia vs K), Silhouette Score curve, and cluster profile summaries.
   - **DBSCAN tab**: `eps` and `min_samples` sliders, noise point count, density cluster metrics, and density reachability explanation.
   - **Isolation Forest tab**: `contamination` slider, continuous anomaly scores, and top ranked unusual records.
   - **PCA tab**: 2D interactive scatter plot, explained variance ratios, and component feature loadings.
   - **Combined Ensemble tab**: Voting rule selector (Consensus AND vs Broad OR vs Weighted) and concordance matrix.

4. **Trajectory & Data Explorer**:
   - Searchable, filterable table of all 12 numerical features for every tracked individual.
   - Trajectory Inspector modal with coordinate path drawing.

5. **Surveillance Audit & Export Reports**:
   - Comprehensive Machine Learning Surveillance Summary.
   - Direct PDF and CSV dataset export generated dynamically.

---

## 6. Theoretical Framework & Methodology Justification

### Q1: Why is unsupervised learning appropriate for CCTV surveillance instead of supervised learning?
> **Answer:** In real surveillance deployments, abnormal events occur extremely rarely and in unpredictable, novel ways (the "zero-day" or open-world anomaly problem). Collecting balanced, labeled training datasets of all conceivable crimes or suspicious actions is virtually impossible. Supervised models are blind to unseen patterns. Unsupervised learning models normal human mobility distribution and flags statistically rare anomalies without requiring labeled ground truth.

### Q2: What is the purpose of the Elbow Method and Silhouette Score in K-Means?
> **Answer:** K-Means requires pre-specifying the parameter $K$. The **Elbow Method** plots inertia (within-cluster sum of squared errors) against $K$; the "elbow" represents the point of diminishing returns. The **Silhouette Score** assesses cluster cohesion and separation, bounded between $[-1, 1]$. The $K$ value maximizing the silhouette score represents the optimal clustering structure.

### Q3: How does DBSCAN identify unusual movement?
> **Answer:** Unlike K-Means, DBSCAN does not assume spherical clusters or require specifying $K$. It groups points based on density reachability ($eps$ distance and $min\_samples$). Trajectories situated in sparse, low-density regions of the 12D feature space cannot be connected to any dense corridor and are labeled as **Noise ($-1$)**, representing isolated mobility behaviors.

### Q4: How does Isolation Forest compute an anomaly score?
> **Answer:** Isolation Forest constructs an ensemble of isolation trees by randomly selecting features and random split values. Anomalous points with extreme or rare feature combinations are isolated near the root of the tree with very short average path lengths $h(x)$, whereas normal inliers require deep partitioning. The anomaly score $s(x, n) = 2^{-\frac{E(h(x))}{c(n)}}$ produces a normalized probability where scores close to $1.0$ indicate high anomaly likelihood.

### Q5: Why is StandardScaler mandatory before running clustering or PCA?
> **Answer:** Distance-based algorithms (K-Means, DBSCAN, PCA) rely on Euclidean distance. Features with large numerical spans (e.g., total displacement in hundreds of pixels) would artificially dominate features with small numerical spans (e.g., trajectory straightness bounded in $[0, 1]$). `StandardScaler` standardizes each feature to zero mean ($\mu = 0$) and unit variance ($\sigma = 1$), ensuring equal feature importance.
