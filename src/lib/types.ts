export interface UserProfile {
    id: string;
    full_name?: string;
    avatar_url?: string;
    role: 'admin' | 'student';
}

export interface Course {
  id: string;
  title: string;
  description: string;
  price: number;
  category: 'Data Analysis' | 'Machine Learning' | 'Deep Learning' | 'RAGs & MCPs' | 'AI & IoT';
  image_url: string;
  syllabus: { section: string; topics: string[] }[];
  created_at: string;
}
