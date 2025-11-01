from django.shortcuts import render,HttpResponse,redirect
from .models import *
from django.db.models import Q
from django.contrib import messages
from django.contrib.auth import authenticate
from django.core.files.storage import FileSystemStorage
from datetime import date,datetime,timedelta
from django.contrib.auth import logout
from django.utils.timezone import now




def index(request):
    return render(request,'index.html')


def user_login(request):
    return render(request,'login.html')


def user_registration(request):
    return render(request,'user_registration.html')


def login_action(request):
    u = request.POST.get("username")
    p = request.POST.get("password")

    obj = authenticate(username=u, password=p)
    
    if obj is not None:
        if obj.is_superuser:
            request.session['aname'] = u
            request.session['slogid'] = obj.id
            return redirect('admin_home')
        else:
            messages.add_message(request, messages.INFO, 'Invalid User.')
            return redirect('user_login')
    else:
        try:
            obj1 = Login.objects.get(username=u)
            
            if obj1.password == p: 
                request.session['uname'] = u
                request.session['slogid'] = obj1.login_id
                return redirect('user_home')  

            else:
                messages.add_message(request, messages.INFO, 'Invalid credentials.')
                return redirect('user_login')

        except Login.DoesNotExist:
            messages.add_message(request, messages.INFO, 'Invalid username or password.')
            return redirect('user_login')




from django.contrib.auth.hashers import make_password

def user_action(request):
    if request.method == 'POST':
        username = request.POST.get("username")
        
        username_exists = Login.objects.filter(username=username).exists()

        if username_exists:
            messages.add_message(request, messages.INFO, 'Username already exists. Registration failed.')
            return redirect('user_registration')
        else:
            password = request.POST.get("password")

            # hashed_password = make_password(password) # Securely hash the password
            # tbl1 = Login(username=username, password=hashed_password, status="Approved") 
             
            tbl1 = Login(username=username, password=password, status="Approved")  
            tbl1.save()
            obj = Login.objects.get(username=username)

            u = UserRegister(
                login=obj,
                Name=request.POST.get("Name"),
                phone_number=request.POST.get("phone"),
                Email=request.POST.get("Email"),
                Address=request.POST.get("Address")
            )
            u.save()
            messages.add_message(request, messages.INFO, 'Registered successfully.')
            return redirect('user_registration')
    else:
        return render(request, 'user_registration.html')
    


def admin_home(request):
    if 'aname' in request.session:
     return render(request,'Master/index.html')
    else:
      return redirect('user_login')
       
    
    
def admin_logout(request):
    logout(request)
    request.session.delete()
    return redirect('user_login')



       
    
    
def admin_logout(request):
    logout(request)
    request.session.delete()
    return redirect('user_login')


def user_home(request):
    if 'uname' in request.session:
     data=UserRegister.objects.get(login_id= request.session['slogid'])
     request.session['user_id']=data.user_id
     return render(request,'user/index.html')
    else:
      return redirect('user_login')   
    
def user_logout(request):
    logout(request)
    request.session.delete()
    return redirect('user_login')
    

 
def feedback(request):
    if 'uname' not in request.session:
        return redirect('loginn_login')
    
    user = UserRegister.objects.get(login_id=request.session['slogid'])

    if request.method == 'POST':
        feedback_text = request.POST.get("feedback")
        if feedback_text:
            Feedback.objects.create(
                feedback=feedback_text,
                date=now(),
                user=user
            )
            messages.success(request, 'Submitted successfully')
            return redirect('feedback')
    data = Feedback.objects.filter(user=user)
    return render(request, 'user/feedback.html',{'data': data})

def reply_feedback(request):
    if 'aname' in request.session:
        if request.method == 'POST':
            fd_id = request.POST.get('fd_id')
            reply = request.POST.get('reply')
            
            Feedback.objects.filter(fd_id=fd_id).update(reply=reply)
            messages.success(request, 'Reply submitted successfully.')
            return redirect('reply_feedback') 
            
        else:
            data = Feedback.objects.all() 
            return render(request, 'master/feedback_view.html', {'data': data})
    else:
        return redirect('user_home')


def profile(request):
    if 'uname' not in request.session:
        return redirect('user_login')
    if request.method == 'POST':
        try:
            obj = UserRegister.objects.get(user_id=request.POST.get("user"))
            obj.Name = request.POST.get("Name")
            obj.Email = request.POST.get("Email")
            obj.phone_number = request.POST.get("phone_number")
            obj.Address = request.POST.get("Address")
            obj.save()
            messages.success(request, 'Updated successfully..')
            return redirect('profile')
        except UserRegister.DoesNotExist:
            messages.error(request, 'User not found')
            return redirect('profile')

    data = UserRegister.objects.get(user_id=request.session['user_id'])
    return render(request,'user/user_profile.html', {"data": data})



def user_list(request):
    data = UserRegister.objects.all()
    return render(request, 'master/user_list.html', {'data': data})




from django.shortcuts import render, redirect
from .models import Habit

# Admin Add Habit Page
def add_habit(request):
    message = ''
    if request.method == 'POST':
        name = request.POST.get('name')
        points = request.POST.get('points', 10)
        if name:
            # Avoid duplicate habit name
            if not Habit.objects.filter(name=name).exists():
                Habit.objects.create(name=name, points=points)
                message = 'Habit added successfully!'
            else:
                message = 'Habit already exists!'
        else:
            message = 'Please enter a habit name!'
    return render(request, 'master/add_habit.html', {'message': message})

# Admin Habit List Page
def habit_list(request):
    habits = Habit.objects.all().order_by('id')
    return render(request, 'master/habit_list.html', {'habits': habits})



from django.shortcuts import render, redirect
from .models import Habit, UserHabit, UserRegister
from datetime import date
from django.contrib import messages

# ---------------- User Habit Page ----------------
def my_habits(request):
    if not request.session.get('slogid'):  # Check login
        messages.error(request, "Please login first.")
        return redirect('user_login')

    user_register = UserRegister.objects.get(login_id=request.session['slogid'])
    today = date.today()
    habits = Habit.objects.all()
    user_habits = []

    for habit in habits:
        uh, created = UserHabit.objects.get_or_create(
            user=user_register,
            habit=habit,
            date=today
        )
        user_habits.append(uh)

    # Calculate progress
    total = len(user_habits)
    completed_count = sum(1 for uh in user_habits if uh.completed)
    progress = int((completed_count / total) * 100) if total > 0 else 0

    return render(request, 'user/my_habits.html', {
        'user_habits': user_habits,
        'progress': progress
    })

# ---------------- Toggle Habit (Sticky) ----------------
def toggle_habit(request, habit_id):
    if not request.session.get('slogid'):
        messages.error(request, "Please login first.")
        return redirect('user_login')

    user_register = UserRegister.objects.get(login_id=request.session['slogid'])
    today = date.today()
    habit = Habit.objects.get(id=habit_id)

    uh, created = UserHabit.objects.get_or_create(
        user=user_register,
        habit=habit,
        date=today
    )

    # Only allow marking as completed
    if not uh.completed:
        uh.completed = True
        uh.save()

    return redirect('my_habits')

from django.shortcuts import render, redirect
from datetime import date, timedelta
from .models import UserRegister, UserHabit

def admin_user_habits(request):
    """
    Admin page: shows active users for the current date,
    total points, and badge for top scorer(s)
    """
    # Use today or session-stored next_day
    today = request.session.get('today')
    if today:
        today = date.fromisoformat(today)
    else:
        today = date.today()

    # Get only users who have habits for today
    active_user_ids = UserHabit.objects.filter(date=today).values_list('user', flat=True).distinct()
    users = UserRegister.objects.filter(user_id__in=active_user_ids)

    user_habits_data = []
    highest_points = 0

    for user in users:
        habits = UserHabit.objects.filter(user=user, date=today)
        completed_points = sum([uh.habit.points for uh in habits if uh.completed])
        if completed_points > highest_points:
            highest_points = completed_points

        user_habits_data.append({
            'user': user,
            'habits': habits,
            'total_points': completed_points
        })

    # Assign badge to top scorer(s)
    for data in user_habits_data:
        if data['total_points'] == highest_points and highest_points > 0:
            data['badge'] = "Top Scorer 🏆"
        else:
            data['badge'] = ""

    context = {
        'user_habits_data': user_habits_data,
        'today': today
    }

    return render(request, 'master/user_habits_details.html', context)


def clear_habits(request):
    """
    Clears all today's UserHabit entries automatically
    and advances to next day
    """
    today = date.today()
    UserHabit.objects.filter(date=today).delete()

    # Store next day in session
    next_day = today + timedelta(days=1)
    request.session['today'] = str(next_day)

    return redirect('admin_user_habits')



from django.shortcuts import render
from datetime import date
from .models import UserRegister, UserHabit

def user_leaderboard(request):
    today = date.today()
    users = UserRegister.objects.all()

    leaderboard = []

    # Calculate total points per user (completed habits only)
    for user in users:
        habits = UserHabit.objects.filter(user=user, date=today)
        total_points = sum([uh.habit.points for uh in habits if uh.completed])
        leaderboard.append({
            'user': user,
            'total_points': total_points
        })

    # Sort by points descending
    leaderboard.sort(key=lambda x: x['total_points'], reverse=True)

    # Assign first prize only
    if leaderboard and leaderboard[0]['total_points'] > 0:
        leaderboard[0]['badge'] = "🥇 First Prize"
    for i in range(1, len(leaderboard)):
        leaderboard[i]['badge'] = ""  # no badge for others

    context = {
        'leaderboard': leaderboard,
        'today': today
    }

    return render(request, 'user/leaderboard.html', context)




from django.shortcuts import render, redirect
from datetime import date
from .models import UserHabit, UserRegister

def my_score(request):
    if 'uname' not in request.session:
        return redirect('user_login')

    login_id = request.session['slogid']
    user = UserRegister.objects.get(login_id=login_id)

    today = date.today()
    habits = UserHabit.objects.filter(user=user, date=today)
    total_points = sum([h.habit.points for h in habits if h.completed])

    context = {
        'user': user,
        'total_points': total_points,
        'today': today
    }

    return render(request, 'user/my_score.html', context)




from django.shortcuts import render, redirect
from datetime import date
from .models import UserRegister, UserHabit

def admin_top_scorer(request):
    """
    Admin page: shows only the top scorer(s) of the day
    """
    today = date.today()

    # Get all users who have habits today
    active_user_ids = UserHabit.objects.filter(date=today).values_list('user', flat=True).distinct()
    users = UserRegister.objects.filter(user_id__in=active_user_ids)

    top_users_data = []
    highest_points = 0

    # Calculate points per user
    for user in users:
        habits = UserHabit.objects.filter(user=user, date=today)
        completed_points = sum([uh.habit.points for uh in habits if uh.completed])
        if completed_points > highest_points:
            highest_points = completed_points
        top_users_data.append({
            'user': user,
            'habits': habits,
            'total_points': completed_points
        })

    # Keep only top scorer(s)
    top_users_data = [data for data in top_users_data if data['total_points'] == highest_points and highest_points > 0]

    context = {
        'top_users_data': top_users_data,
        'today': today
    }

    return render(request, 'master/admin_top_scorer.html', context)


def profile(request):
    if 'uname' not in request.session:
        return redirect('user_login')
    if request.method == 'POST':
        try:
            obj = UserRegister.objects.get(user_id=request.POST.get("user"))
            obj.Name = request.POST.get("Name")
            obj.Email = request.POST.get("Email")
            obj.phone_number = request.POST.get("phone_number")
            obj.Address = request.POST.get("Address")
            obj.save()
            messages.success(request, 'Updated successfully..')
            return redirect('profile')
        except UserRegister.DoesNotExist:
            messages.error(request, 'User not found')
            return redirect('profile')

    data = UserRegister.objects.get(user_id=request.session['user_id'])
    return render(request,'user/user_profile.html', {"data": data})
