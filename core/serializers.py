from django.contrib.auth import get_user_model
from rest_framework import serializers

from core.models import Choice, Question

User = get_user_model()


class UserSerializer(serializers.ModelSerializer):
    class Meta:
        model = User
        fields = ('id', 'username', 'email', 'display_name')


class QuestionSerializer(serializers.ModelSerializer):
    owner = UserSerializer(read_only=True)

    class Meta:
        model = Question
        fields = ('id', 'title', 'description', 'owner', 'created_at')
        read_only_fields = ('created_at',)


class ChoiceSerializer(serializers.ModelSerializer):
    class Meta:
        model = Choice
        fields = ('id', 'question', 'name', 'notes', 'created_at')
        read_only_fields = ('created_at',)
