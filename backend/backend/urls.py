from django.contrib import admin
from django.urls import path
from api.views import saludo_inicial

urlpatterns = [
    path('admin/', admin.site.urls),
    path('api/saludo/', saludo_inicial),
]