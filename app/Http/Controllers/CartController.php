<?php

namespace App\Http\Controllers;

use App\Models\Product;
use Hnooz\LaravelCart\Facades\Cart;

use Illuminate\Http\Request;

class CartController extends Controller

{
    
        
    public function index(){

         Cart::remove(2);

        $cart= Cart::all();
        return response()->json(["content"=>$cart,
        'total' =>  Cart::total()

        ]);
        
    }


    public function add(Request $request){

        $product=Product::find($request->productId);

        // Cart::add($product->id, $product->name,$product->price, 1);

        Cart::add(
                $product->id,
                $product->name,
                $product->price,
               $request->qty
            );
 



     return response()->json([
        'items'   => Cart::all(),
        'message' => 'Product added to cart successfully',
        'count' => Cart::count(),
        'total' =>  Cart::total()
    ], 201);

//         //   Cart::add(
//         //     $request['id'],
//         //     $request['name'],
//         //     $request['price'],
//         //     $request['quantity'] ?? 1,
       
//         // );

//         // return response()->json(Cart::content(),200);


    }


    public function update(){

    }

    public function remove($id){

    Cart::remove($id);

    return response()->json([
        'items' => Cart::all(),
        'count' => Cart::count(),
        'total' => Cart::total(),
        'message' => 'Product removed from cart successfully'
    ]);
}


    }


