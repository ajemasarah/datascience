/*
          # [Data] Add New Courses
          [Inserts new course data for Deep Learning, RAGs, and MCPs categories into the public.courses table.]

          ## Query Description: [This is a safe data insertion operation. It adds 13 new rows to the 'courses' table. There is no risk of data loss or modification to existing data. No backup is required.]
          
          ## Metadata:
          - Schema-Category: "Data"
          - Impact-Level: "Low"
          - Requires-Backup: false
          - Reversible: true
          
          ## Structure Details:
          - Table: public.courses
          - Columns: title, description, price, category, image_url, syllabus
          
          ## Security Implications:
          - RLS Status: Enabled
          - Policy Changes: No
          - Auth Requirements: None for this script.
          
          ## Performance Impact:
          - Indexes: None
          - Triggers: None
          - Estimated Impact: Negligible.
          */
INSERT INTO public.courses (title, description, category, price, image_url, syllabus)
VALUES
    -- RAGs and Monte Carlo Predictions
    ('Retrieval-Augmented Generation: Smarter AI', 'Learn how to build smarter AI systems that can retrieve and incorporate external knowledge for more accurate and context-aware responses.', 'RAGs & MCPs', 75.00, 'https://images.unsplash.com/photo-1677756223225-4bb323d0f1ca?q=80&w=2070&auto=format&fit=crop', '[{"section": "Introduction to RAGs", "topics": ["What is RAG", "Core Components", "Use Cases"]}, {"section": "Building a RAG Pipeline", "topics": ["Vector Databases", "Retrieval Models", "Generative Models"]}]'),
    ('Monte Carlo Methods for Predictive Modeling', 'Master the art of simulation and statistical modeling using Monte Carlo methods to predict outcomes and quantify uncertainty.', 'RAGs & MCPs', 65.00, 'https://images.unsplash.com/photo-1599339942293-86457dd46389?q=80&w=1974&auto=format&fit=crop', '[{"section": "Fundamentals of Probability", "topics": ["Random Variables", "Probability Distributions"]}, {"section": "Monte Carlo Simulation", "topics": ["Algorithm Design", "Variance Reduction", "Applications in Finance"]}]'),
    ('Probabilistic AI: Monte Carlo & RAG Techniques', 'A comprehensive course combining two powerful AI techniques to build advanced probabilistic models for complex problem-solving.', 'RAGs & MCPs', 80.00, 'https://images.unsplash.com/photo-1696253900630-a8379493a393?q=80&w=2070&auto=format&fit=crop', '[{"section": "Hybrid Model Theory", "topics": ["Combining Retrieval and Simulation", "Bayesian Inference"]}, {"section": "Practical Implementation", "topics": ["Case Studies", "Project Work"]}]'),
    ('Building Intelligent Systems with RAGs', 'A project-based course focused on the practical application of Retrieval-Augmented Generation to build chatbots, search engines, and more.', 'RAGs & MCPs', 78.00, 'https://images.unsplash.com/photo-1526628953301-3e589a6a8b74?q=80&w=1974&auto=format&fit=crop', '[{"section": "Chatbot Architecture", "topics": ["Intent Recognition", "Dialogue Management"]}, {"section": "Advanced RAG", "topics": ["Fine-tuning Retrievers", "Knowledge Graphs"]}]'),
    ('Uncertainty & Simulation in AI', 'Explore the core principles of Monte Carlo simulation for quantifying uncertainty in AI predictions and decision-making processes.', 'RAGs & MCPs', 70.00, 'https://images.unsplash.com/photo-1551288049-bebda4e38f71?q=80&w=2070&auto=format&fit=crop', '[{"section": "Sources of Uncertainty", "topics": ["Aleatoric vs Epistemic", "Model Uncertainty"]}, {"section": "Simulation Techniques", "topics": ["Markov Chain Monte Carlo (MCMC)", "Applications"]}]'),
    ('Hybrid AI: Combining Retrieval and Generation', 'Dive deep into the architecture of hybrid AI systems that leverage both large language models and external knowledge bases.', 'RAGs & MCPs', 80.00, 'https://images.unsplash.com/photo-1682521978388-c9f04a44f103?q=80&w=2070&auto=format&fit=crop', '[{"section": "System Design", "topics": ["Data Flow", "API Integration"]}, {"section": "Evaluation Metrics", "topics": ["Faithfulness", "Relevance"]}]'),
    
    -- Deep Learning
    ('Deep Learning Fundamentals: CNNs & RNNs', 'An introductory course covering the two most important architectures in deep learning: Convolutional and Recurrent Neural Networks.', 'Deep Learning', 80.00, 'https://images.unsplash.com/photo-1507146153580-69a196d2ba21?q=80&w=2070&auto=format&fit=crop', '[{"section": "Neural Network Basics", "topics": ["Perceptrons", "Backpropagation"]}, {"section": "CNNs & RNNs", "topics": ["Convolutional Layers", "LSTM & GRU"]}]'),
    ('Convolutional Neural Networks for Image Analysis', 'A specialized course on using CNNs for tasks like image classification, object detection, and semantic segmentation.', 'Deep Learning', 80.00, 'https://images.unsplash.com/photo-1583339522870-0d9f2127a69a?q=80&w=2070&auto=format&fit=crop', '[{"section": "CNN Architectures", "topics": ["LeNet", "AlexNet", "VGG", "ResNet"]}, {"section": "Advanced Techniques", "topics": ["Transfer Learning", "Data Augmentation"]}]'),
    ('Recurrent Neural Networks for Time Series & NLP', 'Learn to model sequential data using RNNs, LSTMs, and GRUs for natural language processing and time series forecasting.', 'Deep Learning', 80.00, 'https://images.unsplash.com/photo-1611606063065-ee7946f0b34a?q=80&w=1974&auto=format&fit=crop', '[{"section": "Sequence Modeling", "topics": ["Handling Sequential Data", "Embeddings"]}, {"section": "Applications", "topics": ["Sentiment Analysis", "Stock Price Prediction"]}]'),
    ('Neural Networks from Scratch to Deployment', 'Build and deploy your own neural networks using Python, understanding every component from the ground up.', 'Deep Learning', 80.00, 'https://images.unsplash.com/photo-1555949963-ff9fe0c870eb?q=80&w=2070&auto=format&fit=crop', '[{"section": "Python Implementation", "topics": ["NumPy for NN", "Building Layers"]}, {"section": "Deployment", "topics": ["Flask/FastAPI", "Docker", "Cloud Deployment"]}]'),
    ('Advanced Deep Learning Architectures', 'Go beyond the basics and explore advanced models like Transformers, GANs, and Autoencoders.', 'Deep Learning', 80.00, 'https://images.unsplash.com/photo-1698842103323-47a329c6a798?q=80&w=2070&auto=format&fit=crop', '[{"section": "Attention Mechanisms", "topics": ["Self-Attention", "The Transformer Model"]}, {"section": "Generative Models", "topics": ["Generative Adversarial Networks", "Variational Autoencoders"]}]'),
    ('Deep Learning with TensorFlow & PyTorch', 'A practical guide to building deep learning models using the two most popular frameworks in the industry.', 'Deep Learning', 80.00, 'https://images.unsplash.com/photo-1633435639599-3c9b9aa25585?q=80&w=1932&auto=format&fit=crop', '[{"section": "TensorFlow Basics", "topics": ["Tensors", "Keras API"]}, {"section": "PyTorch Basics", "topics": ["Tensors", "Autograd", "nn.Module"]}]'),
    ('AI Vision & Language: Deep Learning in Action', 'Explore the intersection of computer vision and NLP, tackling tasks like image captioning and visual question answering.', 'Deep Learning', 80.00, 'https://images.unsplash.com/photo-1678559833203-71655a6a3b2a?q=80&w=2070&auto=format&fit=crop', '[{"section": "Multimodal Learning", "topics": ["Combining Vision and Text", "Fusion Techniques"]}, {"section": "Advanced Projects", "topics": ["Image Captioning Models", "VQA Systems"]}]');
