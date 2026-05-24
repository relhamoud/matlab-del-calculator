# MATLAB Damage Equivalent Load (DEL) Calculator

This repository contains a simple MATLAB function to compute the **Damage Equivalent Load (DEL)** using rainflow cycle counting.

---

## 📌 Theory

DEL is computed as:

\[
DEL = \left(\frac{\sum n_i S_i^m}{T}\right)^{1/m}
\]

Where:
- \( n_i \) = number of cycles  
- \( S_i \) = load/stress range  
- \( m \) = Wohler exponent  
- \( T \) = duration of the signal  

---

## 📂 Files

- `compute_DEL.m` → Main function to compute DEL

---

## ⚙️ Requirements

- MATLAB (R2016+ recommended)
- `rainflow()` function (built-in in recent MATLAB versions)

---

## 🚀 Usage

```matlab
signal = randn(1000,1);
DEL = compute_DEL(signal, 4, 600);