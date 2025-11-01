from django.urls import path 
from . import views
urlpatterns = [
    path('', views.index,name="index"),
    path('index/', views.index,name="index"),
    path("user_login/",views.user_login,name="user_login"),
    path("user_registration/",views.user_registration,name="user_registration"),
    path("login_action/",views.login_action,name="login_action"),
    path("user_action/",views.user_action,name="user_action"),
    path("admin_home/",views.admin_home,name="admin_home"),
    path("user_home/",views.user_home,name="user_home"),
    path("user_logout/",views.user_logout,name="user_logout"),
    path("admin_logout/",views.admin_logout,name="admin_logout"),
    path('feedback/',views.feedback,name="feedback"), 
    path('reply_feedback/',views.reply_feedback,name="reply_feedback"), 
    path("profile/",views.profile,name="profile"),
    path('user_list/', views.user_list, name='user_list'),
    path('add_habit/', views.add_habit, name='add_habit'),
    path('habit_list/', views.habit_list, name='habit_list'),
    path('my_habits/', views.my_habits, name='my_habits'),
    path('toggle_habit/<int:habit_id>/', views.toggle_habit, name='toggle_habit'),

    path('leaderboard/', views.user_leaderboard, name='user_leaderboard'),

    path('my-score/', views.my_score, name='my_score'),


    path('admin_user_habits/', views.admin_user_habits, name='admin_user_habits'),
    path('clear_habits/', views.clear_habits, name='clear_habits'),
    path('admin_top_scorer/', views.admin_top_scorer, name='admin_top_scorer'),
    path("profile/",views.profile,name="profile"),






]