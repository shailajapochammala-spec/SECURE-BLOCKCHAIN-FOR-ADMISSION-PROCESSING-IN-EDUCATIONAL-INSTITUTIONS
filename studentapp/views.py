from django.shortcuts import render,redirect
from studentapp.models import Studentsmodel,applicationmodel
from adminapp.views import *
from django.contrib import messages
import random
from studentapp.blockchainalgo import admission_blockchain
# Create your views here.

def main_studentregistration(request):
    
    if request.method == "POST" and request.FILES['photo']:
        
        name = request.POST.get("name")
        father = request.POST.get("fname")
        email = request.POST.get("email")
        phone = request.POST.get("phone")
        date_of_birth = request.POST.get("dob")
        city = request.POST.get("city")
        photo = request.FILES["photo"]
        gender = request.POST.get("male")
        password =request.POST.get("password")
        
        try:
            Studentsmodel.objects.get(email=email)
            messages.info(request,"email already existed")
            return redirect('main_studentregistration')
        except:
            
            Studentsmodel.objects.create(
                name = name,
                father = father,
                email = email,
                phone = phone,
                date_of_birth = date_of_birth,
                city = city,
                photo = photo,
                gender = gender,
                password = password
            )
            messages.success(request,"Student Registered Sucessfully")
            return redirect('main_studentlogin')

        
    return render(request,"main/main-studentregistration.html")

def main_studentlogin(request):
    if request.method == "POST":
        
        emaill = request.POST.get("email")
        passwordd = request.POST.get("password")
        print(emaill,passwordd)
        
        try:    
            student_registration = Studentsmodel.objects.get(email=emaill,password=passwordd)
            request.session['student_id'] = student_registration.student_id
            
            messages.success(request,'login successfully')
            return redirect("student_dashboard")
        
        except:
            messages.error(request,'invalid email and password')
            return redirect("main_studentlogin")
    
    return render(request,"main/main-studentlogin.html")

def student_dashboard(request):
    # student_id = request.session[student_id]
    # try:
    #     c = Studentsmodel.objects.all().count()
    #     return render(request, "student/student-dashboard.html",{'c':c })
    
    # except:
    students = Studentsmodel.objects.all().count()
    applications = applicationmodel.objects.all().count()
    student_course = adminmodel.objects.all().count()
    print(student_course)
    context = {
        "students":students,
        "applications":applications,
        "student_course":student_course
        
    }
    return render(request,"student/student-dashboard.html",context)

def student_courses(request):
    student_course = adminmodel.objects.all()
    return render(request,"student/student-courses.html",{'data':student_course})

def student_application(request,id):
    # field = adminmodel.objects.get(course_id = id)
    student_id = request.session['student_id']
    student = Studentsmodel.objects.get(student_id=student_id)
    application = adminmodel.objects.get(course_id = id)
    
    
    
    if request.method == "POST" :
        name = request.POST.get("name")
        father = request.POST.get("father")
        mobile = request.POST.get("mobile")
        email = request.POST.get("email")
        country = request.POST.get("country")
        religion = request.POST.get("religion")
        gender = request.POST.get("gender")
        city = request.POST.get("city")
        course = request.POST.get("course")
        aadhar = request.FILES["aadhar"]
        certificates = request.FILES["certificates"]
        Last_qualifications = request.FILES["Last_qualifications"]
        print(email,'this my email')
        
        try:
            applicationmodel.objects.get(email = email)
            messages.info(request,"email already exists")
            return redirect('student_application',id=id)
        
        except:

            print("excepttttt")
            blockchain = applicationmodel.objects.create(
                name = name,
                father = father,
                student = student,
                mobile = mobile,
                email = email,
                country = country,
                religion = religion,
                gender = gender,
                city = city,
                course = course,
                aadhar = aadhar,
                certificates = certificates,
                Last_qualifications = Last_qualifications,
            )
            
            key = "sfa84dfasdfkj234sfa84dfasdfkj234"
            #creating initial block
            initial_block = admission_blockchain (key,[str(blockchain.name),str(blockchain.father),str(blockchain.student),str(blockchain.email),str(blockchain.country)])
            print(initial_block.block_data)
            print(initial_block.block_hash)
            blockchain.block1 = initial_block.block_hash
            
            
            second_block = admission_blockchain(initial_block.block_hash,[str(blockchain.religion),str(blockchain.mobile),str(blockchain.gender),str(blockchain.city),str(blockchain.course),str(blockchain.course)])
            print(second_block.block_data)
            print(second_block.block_hash)
            blockchain.block2 = second_block.block_hash
            
            
            
            
            #creating Third block
            third_block = admission_blockchain(second_block.block_hash,[str(blockchain.aadhar),str(blockchain.certificates),str(blockchain.Last_qualifications)])
            print(third_block.block_data)
            print(third_block.block_hash)
            blockchain.block3 = third_block.block_hash
            blockchain.save()
        
            messages.success(request,"Student application has send Sucessfully")
            return redirect('student_courses')

    return render(request,"student/student-application.html",{'data':application,'student':student})

def student_myprofile(request):
    id = request.session['student_id']
    student = Studentsmodel.objects.get(student_id=id)
    if request.method == "POST":
        Name = request.POST.get('first_name')
        mobile = request.POST.get('mobile')
        fathers = request.POST.get('father_name')
        emails = request.POST.get('email')
        date_of_birth = request.POST.get('date')
        location = request.POST.get('city')
        
        if len(request.FILES) !=0:
            image = request.FILES['file']
            print(image,"tiger")
            student.name = Name
            student.phone = mobile
            student.father = fathers
            student.email = emails
            student.date_of_birth = date_of_birth
            student.city = location
            student.photo = image
            student.save()
            
        else:
            student.name = Name
            student.phone = mobile
            student.father = fathers
            student.email = emails
            student.date_of_birth = date_of_birth
            student.city = location
            student.save()
        messages.success(request,"profile has been updated successfully")    
        return redirect('student_myprofile')
    return render(request,"student/student-myprofile.html",{"user":student})


     