<?php

namespace App\Http\Controllers;

use App\Http\Resources\ProductResource;
use App\Models\Product;
use App\Models\User;
use Illuminate\Http\Request;
use Symfony\Contracts\Service\Attribute\Required;
use Illuminate\Support\Str;

class ProductController extends Controller
{
    

        public function index(){

            // dd(request()->header('Bearer-Token')); 
 
            // if(User::where('token',request()->header('Bearer-Token'))->first()){

                

            // return response()->json(
            //     [

            //     "data"=>$products,
            //     "message"=>'success'

            // ]);
           $products=Product::all();

            return  ProductResource::collection($products);

        

            return response()->json(['data'=>"401 Unauthorized"],401);

        }
    

        public function store( Request $request){

            $request->validate([
                'name'  => "required|string|min:3|max:100",
                'price' => "required|numeric|min:1",
                'image' => "required|image|mimes:jpg,jpeg,png,webp|max:2048",
                'desc'  => "required|string|max:300",
            ]);

            $imageName = time() .'_' . Str::random(5) .'.' . $request->image->extension();
    $request->image->move(public_path('images'), $imageName);

            $request['image']=$imageName;

           $product=Product::create($request->all());

            return response()->json($product,201);

        }

        public function update( $id,Request $request){
            
    $product = Product::findOrFail($id);



    

$request->validate([
    'name'  => "required|string|min:3",
    'price' => "required|numeric",
    'desc'  => "required|string|max:300",
    'image' => "nullable|image|mimes:jpg,jpeg,png,webp|max:2048",
]);



    

    $data = $request->all();

    if ($request->image) {
        $imageName = time().'_'.Str::random(5).'.'. $request->image->extension();
        $request->image->move(public_path('images'), $imageName);
        $data['image'] = $imageName;
    } 
    else {
        $data['image'] = $product->image;
    }

    $product->update($data);

    return response()->json([
        "message" => "Product updated successfully",
        "data"    => $product
    ], 202);
}






        public function show($id){

          $product= Product::find($id);  

          if(!$product){

            return response()->json([

                "data"=>null,
                "message"=>'error'

            ]);


          }

            // return response()->json( [

            //     "data"=>$product,
            //     "message"=>'success'
            // ]);

            return new ProductResource($product);

        }


        public function destroy($id){



        $product = Product::find($id);

            if(!$product){

                return response()->json([

                    "data"=>null,

                    'error'=>"delted is product"


                ]); 
             }
                
                        $product->delete();
                        return response()->json([], 204);
          
       
            }
         


        

    }

