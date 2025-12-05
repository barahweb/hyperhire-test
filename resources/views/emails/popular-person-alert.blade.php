<x-mail::message>
    # Popular Person Alert!

    A person has reached more than **50 likes** on the platform!

    ## Person Details

    **Name:** {{ $person->name }}
    **Total Likes:** {{ $likeCount }}
    **Location:** {{ $person->location }}
    **Age:** {{ $person->age }}

    Thanks
</x-mail::message>