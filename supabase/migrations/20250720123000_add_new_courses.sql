/*
          # [Data] Add New Courses
          [This operation inserts 13 new courses into the 'courses' table, covering the categories of 'Deep Learning' and 'RAGs & MCPs'.]

          ## Query Description: [This is a safe data insertion operation. It adds new rows to the 'courses' table without modifying or deleting any existing data. No backup is required for this action.]
          
          ## Metadata:
          - Schema-Category: "Data"
          - Impact-Level: "Low"
          - Requires-Backup: false
          - Reversible: true
          
          ## Structure Details:
          - Table: public.courses
          - Operation: INSERT
          
          ## Security Implications:
          - RLS Status: Enabled
          - Policy Changes: No
          - Auth Requirements: None for this script.
          
          ## Performance Impact:
          - Indexes: None
          - Triggers: None
          - Estimated Impact: Negligible performance impact.
          */

INSERT INTO public.courses (title, description, price, category, image_url, syllabus)
VALUES
-- RAGs & MCPs Courses
(
  'Retrieval-Augmented Generation: Smarter AI',
  'Build advanced AI systems that access external knowledge to provide more accurate, context-aware, and verifiable responses.',
  85.00,
  'RAGs & MCPs',
  'https://images.unsplash.com/photo-1677756119517-756a188d2d94?q=80&w=2070&auto=format&fit=crop',
  '[
    {"section": "Introduction to RAG", "topics": ["What is Retrieval-Augmented Generation?", "Dense Passage Retrieval (DPR)", "The RAG Pipeline"]},
    {"section": "Advanced RAG Techniques", "topics": ["Fusion-in-Decoder Models", "Query Transformations", "Evaluating RAG Systems"]},
    {"section": "Practical Applications", "topics": ["Building a Q&A Bot", "Fact-Checking Systems", "Enterprise Search"]}
  ]'
),
(
  'Monte Carlo Methods for Predictive Modeling',
  'Master the art of simulation and statistical modeling using Monte Carlo methods to predict outcomes and quantify uncertainty in complex systems.',
  85.00,
  'RAGs & MCPs',
  'https://images.unsplash.com/photo-1591696337234-3c7b9e32a6e9?q=80&w=2070&auto=format&fit=crop',
  '[
    {"section": "Fundamentals of Probability", "topics": ["Probability Distributions", "Random Variables", "Sampling Techniques"]},
    {"section": "Monte Carlo Simulation", "topics": ["Algorithm Design", "Variance Reduction", "Markov Chain Monte Carlo (MCMC)"]},
    {"section": "Applications", "topics": ["Financial Modeling", "Scientific Research", "Game AI"]}
  ]'
),
(
  'Probabilistic AI: Monte Carlo & RAG Techniques',
  'Explore the frontier of AI by combining probabilistic methods with retrieval-augmented generation for more robust and intelligent systems.',
  85.00,
  'RAGs & MCPs',
  'https://images.unsplash.com/photo-1555431182-0a5d6b429535?q=80&w=2070&auto=format&fit=crop',
  '[
    {"section": "Bayesian Inference", "topics": ["Bayes'' Theorem", "Probabilistic Models", "Uncertainty Quantification"]},
    {"section": "Integrating RAG with Probabilistic Models", "topics": ["Conditional Generation", "Stochastic Search", "Hybrid Architectures"]},
    {"section": "Case Studies", "topics": ["Reliable Chatbots", "Medical Diagnosis Aids", "Risk Assessment Tools"]}
  ]'
),
(
  'Building Intelligent Systems with RAGs',
  'A hands-on course focused on the engineering challenges and solutions for deploying robust, scalable RAG-based applications.',
  85.00,
  'RAGs & MCPs',
  'https://images.unsplash.com/photo-1550751827-4bd374c3f58b?q=80&w=2070&auto=format&fit=crop',
  '[
    {"section": "System Architecture", "topics": ["Vector Databases", "Retriever-Generator Pipelines", "Caching Strategies"]},
    {"section": "Scalability and Optimization", "topics": ["Efficient Indexing", "Model Quantization", "Latency Reduction"]},
    {"section": "Deployment", "topics": ["Deploying on Cloud Services", "Monitoring and Maintenance", "CI/CD for RAGs"]}
  ]'
),
(
  'Uncertainty & Simulation in AI',
  'Learn why quantifying uncertainty is critical for trustworthy AI and how to use Monte Carlo simulations to model and manage it.',
  85.00,
  'RAGs & MCPs',
  'https://images.unsplash.com/photo-1634017837443-05f135435443?q=80&w=2070&auto=format&fit=crop',
  '[
    {"section": "Sources of Uncertainty", "topics": ["Aleatoric vs. Epistemic Uncertainty", "Model Uncertainty", "Data Uncertainty"]},
    {"section": "Simulation Techniques", "topics": ["Bootstrapping", "Permutation Tests", "Advanced MCMC"]},
    {"section": "Communicating Uncertainty", "topics": ["Visualizing Distributions", "Confidence Intervals", "Decision Making Under Uncertainty"]}
  ]'
),
(
  'Hybrid AI: Combining Retrieval and Generation',
  'Go beyond standard LLMs by learning to build hybrid models that retrieve factual data and generate fluent, creative text.',
  85.00,
  'RAGs & MCPs',
  'https://images.unsplash.com/photo-1684369175838-34013501c682?q=80&w=1974&auto=format&fit=crop',
  '[
    {"section": "The Best of Both Worlds", "topics": ["Strengths of Retrievers", "Strengths of Generators", "Synergistic Architectures"]},
    {"section": "Implementation Patterns", "topics": ["Pre-training Hybrid Models", "Fine-tuning for Specific Tasks", "Knowledge Grounding"]},
    {"section": "Project: Hybrid AI", "topics": ["Build a domain-specific expert system", "Final Project Deployment"]}
  ]'
),

-- Deep Learning Courses
(
  'Deep Learning Fundamentals: CNNs & RNNs',
  'A comprehensive introduction to the two most fundamental architectures in deep learning: Convolutional and Recurrent Neural Networks.',
  80.00,
  'Deep Learning',
  'https://images.unsplash.com/photo-1696258686454-60082b2c33e2?q=80&w=2070&auto=format&fit=crop',
  '[
    {"section": "Intro to Neural Networks", "topics": ["Perceptrons", "Activation Functions", "Backpropagation"]},
    {"section": "Convolutional Neural Networks (CNNs)", "topics": ["Filters & Kernels", "Pooling Layers", "Image Classification"]},
    {"section": "Recurrent Neural Networks (RNNs)", "topics": ["Handling Sequence Data", "LSTMs & GRUs", "Text Generation"]}
  ]'
),
(
  'Convolutional Neural Networks for Image Analysis',
  'Dive deep into CNNs and build powerful models for image classification, object detection, and segmentation.',
  80.00,
  'Deep Learning',
  'https://images.unsplash.com/photo-1573164713988-8665fc963095?q=80&w=2069&auto=format&fit=crop',
  '[
    {"section": "Core Concepts of CNNs", "topics": ["Convolutional Layers", "Feature Maps", "Stride and Padding"]},
    {"section": "Advanced Architectures", "topics": ["LeNet, AlexNet, VGG", "ResNet, InceptionNet", "Transfer Learning"]},
    {"section": "Computer Vision Tasks", "topics": ["Object Detection with YOLO", "Image Segmentation with U-Net", "Facial Recognition"]}
  ]'
),
(
  'Recurrent Neural Networks for Time Series & NLP',
  'Master RNNs, LSTMs, and Transformers to analyze and predict sequential data, from stock prices to human language.',
  80.00,
  'Deep Learning',
  'https://images.unsplash.com/photo-1611606063065-ee7946f0b343?q=80&w=1974&auto=format&fit=crop',
  '[
    {"section": "Modeling Sequential Data", "topics": ["The Challenge of Sequences", "Vanilla RNNs", "Vanishing Gradients"]},
    {"section": "Advanced Sequence Models", "topics": ["Long Short-Term Memory (LSTM)", "Gated Recurrent Units (GRU)", "Bidirectional RNNs"]},
    {"section": "The Transformer Architecture", "topics": ["Self-Attention Mechanism", "Positional Encodings", "Building a Transformer"]}
  ]'
),
(
  'Neural Networks from Scratch to Deployment',
  'Gain a fundamental understanding by building a neural network from scratch in Python, then learn to deploy it to the cloud.',
  80.00,
  'Deep Learning',
  'https://images.unsplash.com/photo-1526374965328-7f61d4dc18c5?q=80&w=2070&auto=format&fit=crop',
  '[
    {"section": "Building Blocks in NumPy", "topics": ["Implementing Layers", "Writing an Optimizer", "Forward and Backward Pass"]},
    {"section": "From Scratch to Framework", "topics": ["Rebuilding in PyTorch/TensorFlow", "Leveraging High-Level APIs"]},
    {"section": "Deployment", "topics": ["Containerization with Docker", "Creating a REST API with Flask", "Deploying to a Cloud Service"]}
  ]'
),
(
  'Advanced Deep Learning Architectures',
  'Go beyond the basics to explore cutting-edge models like Generative Adversarial Networks (GANs), Transformers, and more.',
  80.00,
  'Deep Learning',
  'https://images.unsplash.com/photo-1507146153580-69a196d2aa13?q=80&w=2070&auto=format&fit=crop',
  '[
    {"section": "Generative Models", "topics": ["Generative Adversarial Networks (GANs)", "Variational Autoencoders (VAEs)", "Creating Synthetic Data"]},
    {"section": "Attention and Transformers", "topics": ["The Attention Mechanism", "BERT and GPT models", "Vision Transformers (ViT)"]},
    {"section": "Graph Neural Networks", "topics": ["Working with Graph Data", "GNN Architectures", "Applications in Social Networks"]}
  ]'
),
(
  'Deep Learning with TensorFlow & PyTorch',
  'A practical, hands-on course comparing and contrasting the two most popular deep learning frameworks for building and training models.',
  80.00,
  'Deep Learning',
  'https://images.unsplash.com/photo-1664574653716-a834b38d83d5?q=80&w=2070&auto=format&fit=crop',
  '[
    {"section": "Framework Fundamentals", "topics": ["Tensor Operations", "Automatic Differentiation", "Building Models"]},
    {"section": "PyTorch Ecosystem", "topics": ["Dynamic Computation Graphs", "PyTorch Lightning", "TorchServe"]},
    {"section": "TensorFlow Ecosystem", "topics": ["Static Computation Graphs", "Keras API", "TensorFlow Extended (TFX)"]}
  ]'
),
(
  'AI Vision & Language: Deep Learning in Action',
  'Explore the exciting intersection of computer vision and NLP, building models that can describe images, answer visual questions, and more.',
  80.00,
  'Deep Learning',
  'https://images.unsplash.com/photo-1678559833203-7161804c8745?q=80&w=2070&auto=format&fit=crop',
  '[
    {"section": "Image Captioning", "topics": ["CNN-RNN Architectures", "Attention for Image Regions", "Evaluating Captions"]},
    {"section": "Visual Question Answering (VQA)", "topics": ["Fusing Text and Image Features", "Multimodal Transformers", "VQA Datasets"]},
    {"section": "Multimodal Applications", "topics": ["Image Search with Text Queries", "Generating Images from Text", "Video Understanding"]}
  ]'
);
</sql>
