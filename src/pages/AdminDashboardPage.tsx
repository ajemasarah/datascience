import { Tabs, TabsContent, TabsList, TabsTrigger } from '@/components/ui/tabs';
import CourseManagement from '@/components/admin/CourseManagement';

const AdminDashboardPage = () => {
  return (
    <div>
      <h1 className="text-3xl font-bold tracking-tight mb-6">Admin Dashboard</h1>
      <Tabs defaultValue="courses">
        <TabsList className="grid w-full grid-cols-2 md:w-[400px]">
          <TabsTrigger value="courses">Course Management</TabsTrigger>
          <TabsTrigger value="blog" disabled>Blog Management (Coming Soon)</TabsTrigger>
        </TabsList>
        <TabsContent value="courses" className="mt-6">
          <CourseManagement />
        </TabsContent>
        <TabsContent value="blog">
          <p>Blog management interface will be here.</p>
        </TabsContent>
      </Tabs>
    </div>
  );
};

export default AdminDashboardPage;
