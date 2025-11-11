import { Progress } from '@/components/ui/progress';

interface PasswordStrengthProps {
  password?: string;
}

const PasswordStrength = ({ password = '' }: PasswordStrengthProps) => {
  const getStrength = () => {
    let score = 0;
    if (password.length >= 8) score++;
    if (/\d/.test(password)) score++;
    if (/[a-z]/.test(password) && /[A-Z]/.test(password)) score++;
    if (/[^A-Za-z0-9]/.test(password)) score++;
    return score;
  };

  const strength = getStrength();
  const progress = (strength / 4) * 100;

  const getStrengthLabel = () => {
    switch (strength) {
      case 0:
      case 1:
        return 'Weak';
      case 2:
        return 'Fair';
      case 3:
        return 'Good';
      case 4:
        return 'Strong';
      default:
        return '';
    }
  };

  const getProgressColor = () => {
    switch (strength) {
      case 0:
      case 1:
        return 'bg-red-500';
      case 2:
        return 'bg-yellow-500';
      case 3:
        return 'bg-blue-500';
      case 4:
        return 'bg-green-500';
      default:
        return 'bg-muted';
    }
  };

  if (!password) return null;

  return (
    <div className="space-y-2">
      <Progress value={progress} className="h-2" indicatorClassName={getProgressColor()} />
      <p className="text-xs text-muted-foreground">
        Password strength: <span className="font-semibold">{getStrengthLabel()}</span>
      </p>
    </div>
  );
};

export default PasswordStrength;
