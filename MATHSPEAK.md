# Dokumentasi MathSpeak untuk BISMA

## Pengenalan

BISMA mengimplementasikan sistem pembacaan matematika yang terinspirasi dari **MathSpeak**, sebuah standar internasional untuk membacakan notasi matematika secara jelas dan tidak ambigu bagi pengguna tunanetra.

## Fitur Utama

### 1. **Pembacaan Pecahan (Fractions)**
```
Input: 1/2
Output Audio: "satu per dua"

Input: 3/4
Output Audio: "tiga per empat"
```

### 2. **Operator Matematika**
| Simbol | Dibaca Sebagai |
|--------|----------------|
| + | tambah |
| - | kurang |
| × | kali |
| ÷ | bagi |
| = | sama dengan |
| < | kurang dari |
| > | lebih dari |
| ≤ | kurang dari atau sama dengan |
| ≥ | lebih dari atau sama dengan |

### 3. **Ekspresi Matematika Lengkap**
```
Input: 1/2 + 1/4 = 3/4
Output Audio: "satu per dua tambah satu per empat sama dengan tiga per empat"

Input: 3/4 - 1/4 = 1/2
Output Audio: "tiga per empat kurang satu per empat sama dengan satu per dua"

Input: 1/2 × 1/2 = 1/4
Output Audio: "satu per dua kali satu per dua sama dengan satu per empat"

Input: 1/2 ÷ 1/2 = 1
Output Audio: "satu per dua bagi satu per dua sama dengan satu"
```

### 4. **Kurung dan Tanda Baca**
| Simbol | Dibaca Sebagai |
|--------|----------------|
| ( ) | buka kurung ... tutup kurung |
| [ ] | buka kurung siku ... tutup kurung siku |
| { } | buka kurung kurawal ... tutup kurung kurawal |

### 5. **Simbol Matematika Lanjutan**
| Simbol | Dibaca Sebagai |
|--------|----------------|
| √ | akar |
| ² | kuadrat |
| ³ | kubik |
| ^ | pangkat |
| π | pi |
| ∞ | tak hingga |
| ∑ | sigma |
| ∫ | integral |
| ° | derajat |
| % | persen |

## Penggunaan dalam Kode

### Import Fungsi
```typescript
import { mathToSpeech, speakFraction, speakMathOperation } from '../lib/audio';
```

### Contoh Penggunaan

#### 1. Membaca Pecahan
```typescript
const spokenText = speakFraction(3, 4);
// Returns: "tiga per empat"
announce(spokenText);
```

#### 2. Membaca Operasi Matematika
```typescript
const operation = "1/2 + 1/4 = 3/4";
const spokenOperation = speakMathOperation(operation);
// Returns: "satu per dua tambah satu per empat sama dengan tiga per empat"
announce(spokenOperation);
```

#### 3. Konversi Manual
```typescript
const expression = "√16 = 4";
const spoken = mathToSpeech(expression);
// Returns: "akar 16 sama dengan 4"
```

## Implementasi di Komponen

### AudioRepresentation.tsx
```typescript
const playFractionTone = (numerator: number, denominator: number) => {
    const spokenFraction = speakFraction(numerator, denominator);
    announce(spokenFraction);
    // Plays: "satu per dua", "tiga per empat", etc.
};
```

### FractionOperations.tsx
```typescript
<button onClick={() => announce(speakMathOperation('1/2 + 1/2 = 1'))}>
    🔊 Dengarkan Contoh
</button>
// Plays: "satu per dua tambah satu per dua sama dengan satu"
```

## Prinsip Desain

1. **Kejelasan (Clarity)**: Setiap simbol matematika diucapkan dengan jelas
2. **Konsistensi (Consistency)**: Simbol yang sama selalu dibaca dengan cara yang sama
3. **Tidak Ambigu (Unambiguous)**: Struktur matematika dijelaskan secara eksplisit
4. **Bahasa Indonesia**: Semua pembacaan menggunakan istilah matematika Indonesia yang baku

## Deteksi Otomatis

Fungsi `speak()` secara otomatis mendeteksi ekspresi matematika:

```typescript
speak("Hasil dari 1/2 + 1/4 adalah 3/4");
// Automatically converts math symbols to spoken form
// Output: "Hasil dari satu per dua tambah satu per empat adalah tiga per empat"
```

## Kecepatan Pembacaan

Untuk konten matematika, kecepatan TTS diperlambat menjadi **0.85** (dari 1.0) untuk memastikan kejelasan maksimal.

## Referensi

Sistem ini terinspirasi dari:
- **MathSpeak** (Abraham Nemeth)
- **ClearSpeak** (ETS Accessibility)
- Standar pembacaan matematika WCAG 2.1

## Pengembangan Lebih Lanjut

Fitur yang dapat ditambahkan:
- [ ] Pembacaan matriks
- [ ] Pembacaan persamaan kompleks
- [ ] Mode verbose vs. brief
- [ ] Dukungan untuk notasi ilmiah
- [ ] Pembacaan grafik dan diagram
