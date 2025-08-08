# 🚀 Intelligent Query–Retrieval System API Documentation

## 📋 Overview

**Intelligent Query–Retrieval System** is an advanced LLM-powered solution that provides intelligent document analysis and insurance claim processing using state-of-the-art language models.

## 🌐 Base URL

### Local Development
```
http://localhost:8000
```

### Production (After Deployment)
```
https://your-app-name.railway.app
```

## 🔐 Authentication

### Bearer Token Authentication
All API endpoints require authentication using a Bearer token:

```
Authorization: Bearer 38729e1fc3f3b2a43bf61b64af6d6536156fb238c4cbc7dc83c6b32bf695a03d
```

**Note**: This is a demo token for the hackathon. In production, you would use proper JWT tokens.

## 📊 API Endpoints

### 1. Health Check
**GET** `/health`

**Description**: Check system health and service status

**Response**:
```json
{
  "status": "healthy",
  "services": {
    "document_processor": "operational",
    "claim_analyzer": "operational"
  },
  "timestamp": 1754664531.4743822
}
```

---

### 2. Root Endpoint
**GET** `/`

**Description**: System information and status

**Response**:
```json
{
  "message": "HackRx 6.0 - Bajaj Finserv LLM Document Processing System",
  "status": "operational",
  "version": "1.0.0",
  "timestamp": 1754664531.4743822,
  "hackathon": "Bajaj Finserv Insurance Claims Processing",
  "deployment": "Live Demo"
}
```

---

### 3. Document Analysis & Q&A
**POST** `/hackrx/run`

**Description**: Main endpoint for document analysis and question answering

**Headers**:
```
Content-Type: application/json
Authorization: Bearer 38729e1fc3f3b2a43bf61b64af6d6536156fb238c4cbc7dc83c6b32bf695a03d
```

**Request Body**:
```json
{
  "documents": "https://hackrx.blob.core.windows.net/assets/policy.pdf?sv=2023-01-03&st=2025-07-04T09%3A11%3A24Z&se=2027-07-05T09%3A11%3A00Z&sr=b&sp=r&sig=N4a9OU0w0QXO6AOIBiu4bpl7AXvEZogeT%2FjUHNO7HzQ%3D",
  "questions": [
    "What is the grace period for premium payment?",
    "What is the waiting period for pre-existing diseases?",
    "Does this policy cover maternity expenses?"
  ]
}
```

**Response**:
```json
{
  "answers": [
    "Based on the document, the grace period for premium payment is typically 15-30 days from the due date...",
    "The waiting period for pre-existing diseases (PED) is usually 2-4 years depending on the policy...",
    "Maternity expenses are typically covered after a waiting period of 9-12 months..."
  ]
}
```

**Features**:
- ✅ **PDF Document Processing**: Downloads and extracts text from PDF URLs
- ✅ **Multiple Questions**: Process multiple questions in a single request
- ✅ **AI-Powered Answers**: Uses OpenAI GPT-3.5-turbo for intelligent responses
- ✅ **Fallback System**: Provides keyword-based answers if AI fails
- ✅ **Error Handling**: Comprehensive error handling and logging

---

### 4. Structured Claim Analysis
**POST** `/api/analyze-claim`

**Description**: Bajaj Finserv hackathon specific endpoint for structured claim analysis

**Headers**:
```
Content-Type: application/json
```

**Request Body**:
```json
{
  "query": "46-year-old male, knee surgery in Pune, 3-month-old insurance policy",
  "document_url": "https://hackrx.blob.core.windows.net/assets/policy.pdf?sv=2023-01-03&st=2025-07-04T09%3A11%3A24Z&se=2027-07-05T09%3A11%3A00Z&sr=b&sp=r&sig=N4a9OU0w0QXO6AOIBiu4bpl7AXvEZogeT%2FjUHNO7HzQ%3D"
}
```

**Response**:
```json
{
  "decision": "rejected",
  "amount": null,
  "justification": "Knee surgery requires 12 months waiting period. Policy is only 3 months old.",
  "clauses_referenced": ["Waiting Period Clause"],
  "confidence": 0.8,
  "processing_time": 1.23
}
```

**Decision Types**:
- `approved`: Claim is approved with payout amount
- `rejected`: Claim is rejected with reason
- `pending`: Requires manual review

**Features**:
- ✅ **Natural Language Parsing**: Extracts age, gender, procedure, location, policy duration
- ✅ **Rule-Based Logic**: Applies insurance rules for waiting periods, exclusions
- ✅ **Structured Output**: Returns JSON with decision, amount, justification
- ✅ **Clause Referencing**: Maps decisions to specific policy clauses
- ✅ **Confidence Scoring**: Provides confidence level for decisions

---

## 🔧 Request/Response Models

### QueryRequest
```python
class QueryRequest(BaseModel):
    documents: str          # Document URL
    questions: List[str]    # List of questions to ask
```

### QueryResponse
```python
class QueryResponse(BaseModel):
    answers: List[str]      # List of AI-generated answers
```

### StructuredClaimRequest
```python
class StructuredClaimRequest(BaseModel):
    query: str              # Natural language claim query
    document_url: str       # Policy document URL
```

### StructuredClaimResponse
```python
class StructuredClaimResponse(BaseModel):
    decision: str           # "approved", "rejected", "pending"
    amount: Optional[float] # Payout amount if approved
    justification: str      # Reason for decision
    clauses_referenced: List[str]  # Policy clauses used
    confidence: float       # Confidence score (0-1)
    processing_time: float  # Processing time in seconds
```

---

## 🧪 Testing Examples

### Test Health Check
```bash
curl http://localhost:8000/health
```

### Test Document Analysis
```bash
curl -X POST http://localhost:8000/hackrx/run \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer 38729e1fc3f3b2a43bf61b64af6d6536156fb238c4cbc7dc83c6b32bf695a03d" \
  -d '{
    "documents": "https://hackrx.blob.core.windows.net/assets/policy.pdf?sv=2023-01-03&st=2025-07-04T09%3A11%3A24Z&se=2027-07-05T09%3A11%3A00Z&sr=b&sp=r&sig=N4a9OU0w0QXO6AOIBiu4bpl7AXvEZogeT%2FjUHNO7HzQ%3D",
    "questions": [
      "What is the grace period for premium payment?",
      "What is the waiting period for pre-existing diseases?"
    ]
  }'
```

### Test Claim Analysis
```bash
curl -X POST http://localhost:8000/api/analyze-claim \
  -H "Content-Type: application/json" \
  -d '{
    "query": "46-year-old male, knee surgery in Pune, 3-month-old insurance policy",
    "document_url": "https://hackrx.blob.core.windows.net/assets/policy.pdf?sv=2023-01-03&st=2025-07-04T09%3A11%3A24Z&se=2027-07-05T09%3A11%3A00Z&sr=b&sp=r&sig=N4a9OU0w0QXO6AOIBiu4bpl7AXvEZogeT%2FjUHNO7HzQ%3D"
  }'
```

---

## 🔍 API Documentation (Swagger)

Visit the interactive API documentation at:
```
http://localhost:8000/docs
```

This provides:
- ✅ **Interactive Testing**: Test endpoints directly from browser
- ✅ **Request/Response Examples**: See all models and examples
- ✅ **Authentication**: Try endpoints with proper authentication
- ✅ **Schema Validation**: Automatic request validation

---

## 🚀 Deployment URLs

After deployment, update your frontend to use the production URL:

```javascript
// In frontend/src/pages/DocumentAnalyzer.js
const API_BASE_URL = "https://your-app-name.railway.app";

// Replace all localhost:8000 with your production URL
```

---

## 🔧 Environment Variables

Set these in your deployment platform:

| Variable | Description | Required |
|----------|-------------|----------|
| `OPENAI_API_KEY` | Your OpenAI API key | No (fallback available) |
| `PINECONE_API_KEY` | Your Pinecone API key | No (fallback available) |
| `PORT` | Server port | No (auto-detected) |

---

## 🎯 Hackathon Features

### ✅ **Natural Language Processing**
- Parse queries like "46-year-old male, knee surgery in Pune, 3-month-old insurance policy"
- Extract key details: age, gender, procedure, location, policy duration

### ✅ **Intelligent Decision Making**
- Apply insurance rules and waiting periods
- Check policy exclusions and coverage limits
- Provide structured JSON responses

### ✅ **Document Processing**
- Support PDF, Word, and email documents
- Advanced text extraction and parsing
- Vector-based semantic search with Pinecone

### ✅ **AI-Powered Analysis**
- OpenAI GPT-4 for intelligent responses
- Fallback system for reliability
- Explainable decisions with clause references

---

## 📞 Support

For API issues or questions:
1. Check the `/health` endpoint for system status
2. Review the `/docs` endpoint for interactive documentation
3. Check server logs for detailed error information

**🎉 Your HackRx 6.0 API is ready for the Bajaj Finserv hackathon!**
