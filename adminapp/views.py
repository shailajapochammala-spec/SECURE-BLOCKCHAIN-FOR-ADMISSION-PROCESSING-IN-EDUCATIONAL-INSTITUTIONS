from django.shortcuts import render,redirect
from django.contrib import messages
from adminapp.models import adminmodel,applicationmodel,Studentsmodel
from studentapp.blockchainalgo import admission_blockchain
from django.core.paginator import Paginator
from django.contrib.auth import logout

# Create your views here.

def main_adminlogin(request):
    if request.method == "POST":
        name = request.POST.get("name")
        password = request.POST.get("password")
        
        print(password)
        if name == "admin" and password == "admin":
            messages.success(request,"admin login successfully")
            return redirect("admin_dashboard")
        
        else:
            messages.error(request,"invalid admin name and password")
    return render(request,"main/main-adminlogin.html")

def admin_dashboard(request):
    ts = applicationmodel.objects.all().count()
    pn = applicationmodel.objects.filter(verification_status = "pending").count()
    invalid = applicationmodel.objects.filter(verification_status = "invalid").count()
    ap = applicationmodel.objects.filter(application_status = "accepted").count()
    return render(request,"admin/admin-dashboard.html",{'ts':ts , 'pn':pn , 'invalid':invalid , 'ap':ap})

def admin_addcourse(request):
    
    if request.method == "POST" and request.FILES['photo']:
        
        course = request.POST.get("course")
        subjects = request.POST.get("Subjects")
        discription = request.POST.get("discription")
        photo = request.FILES["photo"]
        
        adminmodel.objects.create(
            course = course,
            subjects = subjects,
            discription = discription,
            photo = photo
        )
        
        
        messages.success(request,"course sucessfully added")
        return redirect("admin_managecourse")   
    return render(request,"admin/admin-addcourse.html")

def admin_editmanagecourse(request,id):
    course_edit = adminmodel.objects.get(course_id = id)
    if request.method == "POST" :
        
        course = request.POST.get('course')
        subjects = request.POST.get('subjects')
        discription = request.POST.get('discription')
        photo = request.POST.get('photo')
        
        if  len(request.FILES) !=0:
            photo = request.FILES['photo']
            course_edit.course = course
            course_edit.subjects = subjects
            course_edit.discription = discription
            course_edit.photo = photo
            course_edit.save()
            
        else:
            course_edit.course = course
            course_edit.subjects = subjects
            course_edit.discription = discription
            course_edit.save()
        messages.success(request,"successfully updated")
    return render(request,"admin/admin-editmanagecourse.html",{"course":course_edit})

def admin_managecourse(request):
    s = adminmodel.objects.all().order_by('-course_id')
    return render(request,"admin/admin-managecourse.html",{"admin":s})

def admin_viewaccepted(request):
    accepted = applicationmodel.objects.filter(application_status = "accepted")
    
    paginator = Paginator(accepted,4)
    pageno = request.GET.get('page')
    view_accepted = paginator.get_page(pageno)
    return render(request,"admin/admin-viewaccepted.html",{'data':view_accepted})

def admin_viewinvalidapplication(request):
    invalid = applicationmodel.objects.filter(verification_status = "invalid")
    
    paginator = Paginator(invalid,4)
    pageno = request.GET.get('page')
    invalid_application = paginator.get_page(pageno)
    return render(request,"admin/admin-viewinvalidapplication.html",{'invalid':invalid_application})

def admin_viewpendingapplication(request):
    viewapplication = applicationmodel.objects.filter(application_status = "pending").exclude(verification_status = "invalid")
    
    paginator = Paginator(viewapplication,4)
    pageno = request.GET.get('page')
    application = paginator.get_page(pageno)
    return render(request,"admin/admin-viewpendingapplication.html",{'data':application})

def admin_viewstudent(request):
    viewstudent = applicationmodel.objects.all().order_by('-student_id')
    
    paginator = Paginator(viewstudent,4)
    pageno = request.GET.get('page')
    student = paginator.get_page(pageno)
    return render(request,"admin/admin-viewstudent.html",{'data':student})

def accept_application(request,id):
    
    a=applicationmodel.objects.get(pk =id)
    a.application_status = 'accepted'
    a.save(update_fields = ['verification_status'])
    a.save()
  
    return redirect("admin_viewpendingapplication")


def reject_application(request,id):
    
    a=applicationmodel.objects.get(pk = id)
    a.application_status = 'rejected'   
    a.save(update_fields = ['verification_status'])
    a.save()
  
    return redirect("admin_viewpendingapplication")

def verify_application(request,id):
    student= applicationmodel.objects.get(pk = id)
    
    
    key = "sfa84dfasdfkj234sfa84dfasdfkj234"
    
    #creating initial block
    initial_block = admission_blockchain (key,[str(student.name),str(student.father),str(student.student),str(student.email),str(student.country)])
    print(initial_block.block_data)
    print(initial_block.block_hash)
    # student.block1 = initial_block.block_hash
    
    
    second_block = admission_blockchain(initial_block.block_hash,[str(student.religion),str(student.mobile),str(student.gender),str(student.city),str(student.course),str(student.course)])
    print(second_block.block_data)
    print(second_block.block_hash)
    # student.block2 = second_block.block_hash
    
    
    
    
    #creating Third block
    third_block = admission_blockchain(second_block.block_hash,[str(student.aadhar),str(student.certificates),str(student.Last_qualifications)])
    print(third_block.block_data)
    print(third_block.block_hash)
    # student.block3 = third_block.block_hash
    
    if (student.block1 == initial_block.block_hash and student.block2 == second_block.block_hash) and (student.block3 == third_block.block_hash):
        
        
    
        a=applicationmodel.objects.get(pk = id)
        a.verification_status = 'valid'
        a.save(update_fields = ['verification_status'])
        messages.success(request, "The data is valid")
        return render(request,"admin/admin-verify.html",{'i':a})
        
    else:
        a=applicationmodel.objects.get(pk = id)
        a.verification_status = 'invalid'
        a.save(update_fields = ['verification_status'])
        messages.info(request, "Data has been tampered in Blockchain network")
    return render(request,"admin/admin-verify.html",{'i':a})
    
    

def admin_verify(request,a,student_id):
    verify=applicationmodel.objects.get(pk = a)
    # messages.success(request, "Data is valid")
    # student_id = request.session['student_id']
    
    
    return render(request,"admin/admin-verify.html",{'i':verify})
    


 
def admin_logout(request):
    logout(request)
    messages.success(request, "admin logout successfully")
    return redirect("main-adminlogin")
