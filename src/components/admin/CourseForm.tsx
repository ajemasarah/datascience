import { useEffect } from 'react';
import { useForm, useFieldArray } from 'react-hook-form';
import { zodResolver } from '@hookform/resolvers/zod';
import * as z from 'zod';
import { supabase } from '@/lib/supabase';
import { Course } from '@/lib/types';
import { Button } from '@/components/ui/button';
import { Input } from '@/components/ui/input';
import { Textarea } from '@/components/ui/textarea';
import {
  Dialog,
  DialogContent,
  DialogHeader,
  DialogTitle,
  DialogFooter,
  DialogDescription,
} from '@/components/ui/dialog';
import {
  Form,
  FormControl,
  FormField,
  FormItem,
  FormLabel,
  FormMessage,
} from '@/components/ui/form';
import {
  Select,
  SelectContent,
  SelectItem,
  SelectTrigger,
  SelectValue,
} from '@/components/ui/select';
import { toast } from 'sonner';
import { PlusCircle, Trash2 } from 'lucide-react';

const courseCategories = [
  'Data Analysis',
  'Machine Learning',
  'Deep Learning',
  'RAGs & MCPs',
  'AI & IoT',
] as const;

const syllabusItemSchema = z.object({
  section: z.string().min(1, 'Section title is required.'),
  topics: z.string().min(1, 'Topics are required (comma-separated).'),
});

const courseFormSchema = z.object({
  title: z.string().min(3, 'Title must be at least 3 characters.'),
  description: z.string().min(10, 'Description must be at least 10 characters.'),
  price: z.coerce.number().min(0, 'Price must be a positive number.'),
  category: z.enum(courseCategories),
  image_url: z.string().url('Must be a valid URL.'),
  syllabus: z.array(syllabusItemSchema).min(1, 'At least one syllabus section is required.'),
});

type CourseFormValues = z.infer<typeof courseFormSchema>;

interface CourseFormProps {
  isOpen: boolean;
  setIsOpen: (isOpen: boolean) => void;
  course: Course | null;
  onSuccess: () => void;
}

const CourseForm = ({ isOpen, setIsOpen, course, onSuccess }: CourseFormProps) => {
  const form = useForm<CourseFormValues>({
    resolver: zodResolver(courseFormSchema),
    defaultValues: {
      syllabus: [{ section: '', topics: '' }],
    },
  });

  const { fields, append, remove } = useFieldArray({
    control: form.control,
    name: 'syllabus',
  });

  useEffect(() => {
    if (course) {
      form.reset({
        ...course,
        syllabus: course.syllabus.map(s => ({...s, topics: s.topics.join(', ')}))
      });
    } else {
      form.reset({
        title: '',
        description: '',
        price: 0,
        category: 'Data Analysis',
        image_url: '',
        syllabus: [{ section: '', topics: '' }],
      });
    }
  }, [course, form, isOpen]);

  const onSubmit = async (values: CourseFormValues) => {
    const formattedSyllabus = values.syllabus.map(item => ({
      section: item.section,
      topics: item.topics.split(',').map(topic => topic.trim()),
    }));

    const courseData = {
      ...values,
      syllabus: formattedSyllabus,
    };
    
    let error;
    if (course) {
      // Update existing course
      const { error: updateError } = await supabase
        .from('courses')
        .update(courseData)
        .eq('id', course.id);
      error = updateError;
    } else {
      // Create new course
      const { error: insertError } = await supabase.from('courses').insert([courseData]);
      error = insertError;
    }

    if (error) {
      toast.error(`Failed to save course: ${error.message}`);
    } else {
      toast.success(`Course ${course ? 'updated' : 'created'} successfully!`);
      onSuccess();
    }
  };

  return (
    <Dialog open={isOpen} onOpenChange={setIsOpen}>
      <DialogContent className="sm:max-w-[600px] max-h-[90vh] overflow-y-auto">
        <DialogHeader>
          <DialogTitle>{course ? 'Edit Course' : 'Add New Course'}</DialogTitle>
          <DialogDescription>
            Fill in the details below. Click save when you're done.
          </DialogDescription>
        </DialogHeader>
        <Form {...form}>
          <form onSubmit={form.handleSubmit(onSubmit)} className="space-y-4">
            <FormField
              control={form.control}
              name="title"
              render={({ field }) => (
                <FormItem>
                  <FormLabel>Title</FormLabel>
                  <FormControl><Input {...field} /></FormControl>
                  <FormMessage />
                </FormItem>
              )}
            />
            <FormField
              control={form.control}
              name="description"
              render={({ field }) => (
                <FormItem>
                  <FormLabel>Description</FormLabel>
                  <FormControl><Textarea {...field} /></FormControl>
                  <FormMessage />
                </FormItem>
              )}
            />
             <div className="grid grid-cols-2 gap-4">
                <FormField
                control={form.control}
                name="price"
                render={({ field }) => (
                    <FormItem>
                    <FormLabel>Price</FormLabel>
                    <FormControl><Input type="number" step="0.01" {...field} /></FormControl>
                    <FormMessage />
                    </FormItem>
                )}
                />
                <FormField
                control={form.control}
                name="category"
                render={({ field }) => (
                    <FormItem>
                    <FormLabel>Category</FormLabel>
                    <Select onValueChange={field.onChange} defaultValue={field.value}>
                        <FormControl><SelectTrigger><SelectValue /></SelectTrigger></FormControl>
                        <SelectContent>
                        {courseCategories.map(cat => <SelectItem key={cat} value={cat}>{cat}</SelectItem>)}
                        </SelectContent>
                    </Select>
                    <FormMessage />
                    </FormItem>
                )}
                />
            </div>
            <FormField
              control={form.control}
              name="image_url"
              render={({ field }) => (
                <FormItem>
                  <FormLabel>Image URL</FormLabel>
                  <FormControl><Input placeholder="https://example.com/image.png" {...field} /></FormControl>
                  <FormMessage />
                </FormItem>
              )}
            />
            
            <div>
              <FormLabel>Syllabus</FormLabel>
              <div className="space-y-4 mt-2">
                {fields.map((item, index) => (
                  <div key={item.id} className="flex items-start gap-2 p-3 border rounded-lg">
                    <div className="flex-grow space-y-2">
                      <FormField
                        control={form.control}
                        name={`syllabus.${index}.section`}
                        render={({ field }) => (
                          <FormItem>
                            <FormControl><Input placeholder="Section Title" {...field} /></FormControl>
                            <FormMessage />
                          </FormItem>
                        )}
                      />
                      <FormField
                        control={form.control}
                        name={`syllabus.${index}.topics`}
                        render={({ field }) => (
                          <FormItem>
                            <FormControl><Textarea placeholder="Comma-separated topics (e.g., Topic 1, Topic 2)" {...field} /></FormControl>
                            <FormMessage />
                          </FormItem>
                        )}
                      />
                    </div>
                    <Button type="button" variant="ghost" size="icon" onClick={() => remove(index)} disabled={fields.length <= 1}>
                      <Trash2 className="h-4 w-4 text-destructive" />
                    </Button>
                  </div>
                ))}
                <Button type="button" variant="outline" size="sm" onClick={() => append({ section: '', topics: '' })}>
                  <PlusCircle className="mr-2 h-4 w-4" />
                  Add Section
                </Button>
              </div>
            </div>

            <DialogFooter>
              <Button type="button" variant="ghost" onClick={() => setIsOpen(false)}>Cancel</Button>
              <Button type="submit" disabled={form.formState.isSubmitting}>
                {form.formState.isSubmitting ? 'Saving...' : 'Save Course'}
              </Button>
            </DialogFooter>
          </form>
        </Form>
      </DialogContent>
    </Dialog>
  );
};

export default CourseForm;
