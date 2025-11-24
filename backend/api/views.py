from django.http import JsonResponse

def saludo_inicial(request):
    data = {
        "mensaje": "Conexión exitosa",
        "estado": "Al 100%"
    }
    return JsonResponse(data)