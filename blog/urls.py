from django.urls import path
from . import views   # import your app views

urlpatterns = [
    path('studentapi/', views.StudentAPI.as_view()),

    path('studentapi/<int:pk>/', views.StudentsAPI.as_view()),



]
