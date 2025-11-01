from django.db import models

# Create your models here.
from django.db import models
class Login(models.Model):
    login_id=models.AutoField(primary_key=True)
    username=models.CharField(max_length=50)
    password=models.TextField()
    status=models.CharField(max_length=50)
    class Meta:
        db_table='tbl_login'



class UserRegister(models.Model):
    user_id=models.AutoField(primary_key=True)
    login=models.ForeignKey(Login, on_delete=models.CASCADE)
    Name=models.CharField(max_length=50, null=True)
    phone_number=models.BigIntegerField(null=True)
    Email=models.CharField(max_length=50)
    Address=models.TextField()
    class Meta:
        db_table='tbl_user_register' 



class Feedback(models.Model):
    fd_id = models.AutoField(primary_key=True)
    user = models.ForeignKey(UserRegister, on_delete=models.CASCADE)
    date = models.DateTimeField(auto_now_add=True)
    feedback = models.TextField()
    reply = models.TextField(null=True, blank=True)

    class Meta:
        db_table = 'tbl_feedback'

        
from django.db import models

class Habit(models.Model):
    name = models.CharField(max_length=100, unique=True)
    points = models.IntegerField(default=10)
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

    def __str__(self):
        return self.name
    

class UserHabit(models.Model):
    user = models.ForeignKey(UserRegister, on_delete=models.CASCADE)
    habit = models.ForeignKey(Habit, on_delete=models.CASCADE)
    completed = models.BooleanField(default=False)
    date = models.DateField(auto_now_add=True)  # track per day

    class Meta:
        unique_together = ('user', 'habit', 'date')

    def __str__(self):
        return f"{self.user.Name} - {self.habit.name} ({self.completed})"


