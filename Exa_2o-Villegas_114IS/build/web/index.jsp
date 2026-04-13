<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Control Escolar | Villegas SA de CV</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; }
        .card { border-radius: 15px; border: none; }
        .btn-dark { background-color: #000; }
    </style>
</head>
<body>
<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-5">
            <div class="card shadow-lg p-4">
                <h3 class="text-center fw-bold mb-4">UNIVERSIDAD DE LONDRES</h3>
                <form action="procesar.jsp" method="POST">
                    <div class="mb-3">
                        <label class="form-label">Matrícula</label>
                        <input type="number" name="txtMat" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Nombre</label>
                        <input type="text" name="txtNom" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Carrera</label>
                        <input type="text" name="txtCar" class="form-control" required>
                    </div>
                    <div class="row">
                        <div class="col-6 mb-3">
                            <label class="form-label">Calificación 1</label>
                            <input type="number" step="0.1" name="txtC1" class="form-control" required>
                        </div>
                        <div class="col-6 mb-3">
                            <label class="form-label">Calificación 2</label>
                            <input type="number" step="0.1" name="txtC2" class="form-control" required>
                        </div>
                    </div>
                    <button type="submit" class="btn btn-dark w-100 mt-3">Guardar Alumno</button>
                    <a href="consulta.jsp" class="btn btn-outline-secondary w-100 mt-2">Ver Lista</a>
                </form>
            </div>
        </div>
    </div>
</div>
</body>
</html>