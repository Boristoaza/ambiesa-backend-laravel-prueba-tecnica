<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Usuario;

class UsuarioController extends Controller
{
    public function index()
    {
        return response()->json(Usuario::all());
    }

    public function registrarUsuario(Request $request)
    {
        $usuario = Usuario::create($request->all());

        return response()->json([
            'mensaje' => 'Usuario registrado',
            'usuario' => $usuario
        ], 201);
    }

    public function mostrarUsuario($id)
    {
        $usuario = Usuario::findOrFail($id);

        return response()->json($usuario);
    } 
    
    public function editarUsuario(Request $request, $id)
    {
        $usuario = Usuario::findOrFail($id);

        $datos = $request->validate([
            'identificacion' => 'required|string|max:20',
            'nombre_usuario' => 'required|string|max:100',
            'apellidos' => 'required|string|max:150',
            'nombres' => 'required|string|max:150',
            'fecha_nacimiento' => 'required|date',
            'celular' => 'required|string|max:20',
            'telefono' => 'nullable|string|max:20',
            'correo_personal' => 'required|email',
            'estado_civil' => 'required|string',
            'sexo' => 'required|string',
            'direccion' => 'required|string',
        ]);

        $usuario->update($datos);

        return response()->json([
            'mensaje' => 'Usuario actualizado correctamente',
            'usuario' => $usuario
        ]);
    }
    public function eliminarUsuario($id)
    {
        $usuario = Usuario::findOrFail($id);

        $usuario->delete();

        return response()->json([
            'mensaje' => 'Usuario eliminado correctamente'
        ]);
    }
}