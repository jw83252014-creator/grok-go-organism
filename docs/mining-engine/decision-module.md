# Mining Engine Decision Module Specification

## 1. Purpose
Automate foraging decisions by parameterizing track thresholds, priority scoring, and decision logic based on the identified **feeder chain pattern** (Fast→Medium→Hard→Blocked).

## 2. Identified Tracks
| Track | Funding Sources | Friction Level | Narrative Strategy |
|-------|----------------|----------------|-------------------|
| **Fast** | Emergent Ventures, Google Cloud Start | Low | Novelty (novel insight, new angle) |
| **Medium** | AWS Activate | Medium | Utility (utility, practical application) |
| **Hard** | Microsoft, NVIDIA | High | Paradigm (paradigm shift, new category) |
| **Blocked** | Anthropic | Very High | Principle (principle, foundational claim) |

## 3. Parameterization Framework

### 3.1 Track Thresholds
```
Fast Track:
  - Friction Score: 0-2
  - Target Funding: $0.5M - $2M
  - Decision Threshold: 0.6 (60% confidence to pursue)

Medium Track:
  - Friction Score: 3-5
  - Target Funding: $2M - $10M
  - Decision Threshold: 0.7 (70% confidence to pursue)

Hard Track:
  - Friction Score: 6-8
  - Target Funding: $10M - $50M
  - Decision Threshold: 0.8 (80% confidence to pursue)

Blocked Track:
  - Friction Score: 9+
  - Target Funding: $50M+
  - Decision Threshold: 0.85 (85% confidence to pursue)
```

### 3.2 Priority Scoring Formula
```
Priority Score = (Eligibility × 0.4) + (Extraction Value × 0.3) + (Timing × 0.2) + (Track Fit × 0.1)

Where:
  - Eligibility: 0-1 (meets criteria)
  - Extraction Value: 0-10 (value per extraction)
  - Timing: 0-1 (urgency window)
  - Track Fit: 0-1 (alignment with track narrative)
```

### 3.3 Decision Logic
```
IF Priority Score >= Track Threshold AND Friction Score <= Track Friction:
  → APPROVE foraging action
ELSE IF Friction Score > Track Friction:
  → DELAY (reassess in 7 days)
ELSE IF Priority Score < Track Threshold:
  → REJECT (insufficient confidence)
```

## 4. Implementation Plan
1. **Define parameter ranges** for each track
2. **Build decision engine** that scores candidates
3. **Add priority queue** for submission order
4. **Implement retry logic** for delayed decisions
5. **Export decision log** for post-hoc analysis

## 5. Next Step
Review decision module spec and finalize parameter thresholds before implementation.