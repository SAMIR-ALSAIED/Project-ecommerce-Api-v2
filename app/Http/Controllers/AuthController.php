<?php

namespace App\Http\Controllers;

use App\Models\User;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;


class AuthController extends Controller
{
    

    // public function Register (Request $request){



    //    $user= User::create([

    //     'name'=>$request->name,
    //     'email'=>$request->email,
    // 'password' => Hash::make($request->password),
    //     'token'=> Str::random(70)
    //     ]);

    // $token = $user->createToken("Test-token");
    // return ['token' => $token->plainTextToken];


    // }
    
    
public function register(Request $request)
{
    
    $request->validate([
        'name' => 'required|string|max:255',
        'email' => 'required|email|unique:users,email',
        'password' => 'required|string|min:8',
    ]);


    $user = User::create([
        'name' => $request->name,
        'email' => $request->email,
        'password' => Hash::make($request->password),
        'token' => Str::random(70),
    ]);

    $token = $user->createToken('Test-token')->plainTextToken;

    return response()->json([
        'token' => $token
    ], 201);
}


    
public function login(Request $request)
{
 

    if (auth()->attempt(['email' => $request->email,'password'=> $request->password])) {

        $user = User::where('email', $request->email)->first();
        $token = $user->createToken("Test-token");
    return ['token' => $token->plainTextToken];
      
}

    return response()->json(['data'=>null,

        "error"=>'401 Unauthorized'],422);



        

    }


}

