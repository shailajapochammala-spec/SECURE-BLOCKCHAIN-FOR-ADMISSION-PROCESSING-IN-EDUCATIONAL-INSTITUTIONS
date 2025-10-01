from django.db import models
from io import BytesIO
from django.core.files import File
from PIL import Image
import os

# Create your models here.
class Studentsmodel(models.Model):
    student_id = models.AutoField(primary_key=True)
    name = models.CharField(max_length=50)
    father = models.CharField(max_length=50)
    email = models.EmailField()
    phone = models.CharField(max_length=50)
    date_of_birth = models.CharField(max_length=50)
    city = models.CharField(max_length=50)
    photo = models.ImageField(upload_to='images/', null=True)
    gender = models.CharField(max_length=50)
    password = models.CharField(max_length=50, null=True)
    
    
    def _str_(self) :
        return self.name
    
    class Meta:
        db_table = 'student_registration'
        
class applicationmodel(models.Model):
    application_id = models.AutoField(primary_key=True)
    student = models.ForeignKey(Studentsmodel,on_delete=models.CASCADE,null=True)
    name = models.CharField(max_length=50,null=True)
    father = models.CharField(max_length=50,null=True)
    mobile = models.CharField(max_length=50,null=True)
    email = models.EmailField(null=True)
    country = models.CharField(max_length=50,null=True)
    religion = models.CharField(max_length=50,null=True)
    gender = models.CharField(max_length=50,null=True)
    city = models.CharField(max_length=50,null=True)
    application_status = models.CharField(max_length=50,default="pending",null=True)
    verification_status = models.CharField(max_length=50,default="pending",null=True)
    course = models.CharField(max_length=50,null=True)
    aadhar = models.ImageField(null=True)
    certificates = models.ImageField(null=True)
    Last_qualifications = models.ImageField(null=True)
    block1 = models.CharField(max_length=100,null=True)
    block2 = models.CharField(max_length=100,null=True)
    block3 = models.CharField(max_length=100,null=True)

    class Meta:
        db_table = 'student_application'