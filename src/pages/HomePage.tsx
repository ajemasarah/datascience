import { useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import { Button } from '@/components/ui/button';
import { supabase } from '@/lib/supabase';
import { Course } from '@/lib/types';
import CourseCard from '@/components/CourseCard';
import { Skeleton } from '@/components/ui/skeleton';

const HomePage = () => {
  const [courses, setCourses] = useState<Course[]>([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    const fetchCourses = async () => {
      setLoading(true);
      const { data, error } = await supabase
        .from('courses')
        .select('*')
        .limit(4); // Fetch 4 featured courses

      if (error) {
        console.error('Error fetching courses:', error);
      } else {
        setCourses(data);
      }
      setLoading(false);
    };

    fetchCourses();
  }, []);

  return (
    <div className="space-y-16 md:space-y-24">
      {/* Hero Section */}
      <section className="relative h-[60vh] min-h-[400px] flex items-center justify-center text-center text-white rounded-lg overflow-hidden">
        <div className="absolute inset-0 bg-black opacity-50 z-10"></div>
        <img 
          src="https://images.unsplash.com/photo-1531297484001-80022131f5a1?q=80&w=2020&auto=format&fit=crop" 
          alt="Abstract technology background" 
          className="absolute inset-0 w-full h-full object-cover"
        />
        <div className="relative z-20 p-4">
          <h1 className="text-4xl md:text-6xl font-bold tracking-tight mb-4">
            Master the Future of Technology
          </h1>
          <p className="text-lg md:text-xl max-w-3xl mx-auto text-neutral-200 mb-8">
            Explore expert-led courses in Data Science, AI, and Machine Learning. Your journey to innovation starts here.
          </p>
          <Button size="lg" asChild>
            <Link to="/courses">Browse Courses</Link>
          </Button>
        </div>
      </section>

      {/* Featured Courses Section */}
      <section>
        <h2 className="text-3xl font-bold text-center mb-8">Featured Courses</h2>
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6">
          {loading ? (
            Array.from({ length: 4 }).map((_, index) => (
              <div key={index} className="flex flex-col space-y-3">
                <Skeleton className="h-[200px] w-full rounded-xl" />
                <div className="space-y-2">
                  <Skeleton className="h-4 w-3/4" />
                  <Skeleton className="h-4 w-1/2" />
                </div>
              </div>
            ))
          ) : (
            courses.map((course) => (
              <CourseCard key={course.id} course={course} />
            ))
          )}
        </div>
        <div className="text-center mt-12">
          <Button variant="outline" asChild>
            <Link to="/courses">View All Courses</Link>
          </Button>
        </div>
      </section>
    </div>
  );
};

export default HomePage;
