<?php

namespace App\Http\Controllers;

use App\Models\LikeModel;
use App\Models\PersonModel;
use Illuminate\Http\Request;
use Illuminate\Http\Response;
use Illuminate\Support\Facades\Auth;
use Symfony\Component\HttpFoundation\JsonResponse;

class PersonController extends Controller
{
    public function index() : JsonResponse 
    {
        $getPeoples = PersonModel::where('like_count', '>', 30)->paginate(10);
        return response()->json([
            'data' => $getPeoples
        ], Response::HTTP_OK);
    }

    public function like ($id) : JsonResponse
    {
        $person = PersonModel::findOrFail($id);
        $existingLike = LikeModel::where('user_id', 1)->where('person_id', $id)->first();
        // return response()->json([
        //     'id' => $id,
        //     'existingLike' => $existingLike
        // ]);
        // check if already liked
        try {
            if ($existingLike) {
                if ($existingLike->type === 'like') {
                    return response()->json([
                        'message' => 'You have already liked this person.'
                    ], Response::HTTP_BAD_REQUEST);
                }

                $existingLike->update(['type' => 'like']);
                $person->increment('like_count');
                $person->decrement('dislike_count');

                return response()->json([
                    'message' => 'Person liked successfully.'
                ], Response::HTTP_OK);

            } else {

                LikeModel::create([
                    'user_id' => 1,
                    'person_id' => $id,
                    'type' => 'like',
                ]);

                $person->increment('like_count');

                return response()->json([
                    'message' => 'Person liked successfully.'
                ], Response::HTTP_OK);

            }
        } catch (\Throwable $th) {
                return response()->json([
                'message' => $th->getMessage()
            ], Response::HTTP_BAD_REQUEST);
        }
    }

    public function dislike (PersonModel $person, $id) : JsonResponse
    {
        $person = PersonModel::findOrFail($id);
        // check if already disliked
        $existingLike = LikeModel::where('user_id', 1)->where('person_id', $id)->first();
        if ($existingLike) {
            if ($existingLike->type === 'dislike') {
                return response()->json([
                    'message' => 'You have already disliked this person.'
                ], Response::HTTP_BAD_REQUEST);
            }

            $existingLike->update(['type' => 'dislike']);
            $person->increment('dislike_count');
            $person->decrement('like_count');
            return response()->json([
                'message' => 'Person disliked successfully.'
            ], Response::HTTP_OK);

        } else {
            LikeModel::create([
                'user_id' => 1,
                'person_id' => $id,
                'type' => 'dislike',
            ]);

            $person->increment('dislike_count');
            return response()->json([
                'message' => 'Person disliked successfully.'
            ], Response::HTTP_OK);
        }
    }

    public function likedPeople() : JsonResponse
    {
        $likedPeople = LikeModel::where('user_id', 1)
                        ->where('type', 'like')
                        ->with('person')
                        ->paginate(10);

        return response()->json([
            'data' => $likedPeople->items(),
            'meta' => [
                'current_page' => $likedPeople->currentPage(),
                'total' => $likedPeople->total(),
                'per_page' => $likedPeople->perPage(),
            ]
        ], Response::HTTP_OK);
    }
}
