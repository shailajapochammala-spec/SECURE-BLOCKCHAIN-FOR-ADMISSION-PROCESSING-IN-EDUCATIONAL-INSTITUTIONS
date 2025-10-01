from django.db import models
from io import BytesIO
from django.core.files import File
from studentapp.models import *
from PIL import Image
import os
# Create your models here.
class adminmodel(models.Model):
    course_id = models.AutoField(primary_key=True)
    course = models.CharField(max_length=50)
    subjects = models.CharField(max_length=50)
    discription = models.CharField(max_length=50)
    photo = models.ImageField(upload_to='images/', null=True)
    
    
    class Meta:
        db_table = 'add_course'