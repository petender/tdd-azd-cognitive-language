import os
import unittest
from types import SimpleNamespace
from unittest.mock import MagicMock, mock_open, patch

os.environ.setdefault("FACE_ENDPOINT", "https://example.cognitiveservices.azure.com/")

import faceanalysis


class FaceAnalysisTests(unittest.TestCase):
    def test_local_detection_sends_image_bytes_and_uses_portable_font(self):
        face = SimpleNamespace(
            face_id="face-id",
            face_rectangle=SimpleNamespace(left=0, top=0, width=10, height=10),
        )
        with patch("builtins.open", mock_open(read_data=b"image")), \
             patch.object(faceanalysis, "face_client") as client, \
             patch.object(faceanalysis.Image, "open"), \
             patch.object(faceanalysis.ImageDraw, "Draw", return_value=MagicMock()), \
             patch.object(faceanalysis.ImageFont, "load_default") as font:
            client.detect.return_value = [face]
            result = faceanalysis.analyze_face_local("image.png")

        self.assertEqual(client.detect.call_args.kwargs["image_content"], b"image")
        self.assertEqual(result["face_ids"], ["face-id"])
        font.assert_called_once()

    def test_verification_sends_image_bytes(self):
        face = SimpleNamespace(
            face_id="face-id",
            face_rectangle=SimpleNamespace(left=0, top=0, width=10, height=10),
        )
        with patch("builtins.open", mock_open(read_data=b"image")), \
             patch.object(faceanalysis, "face_client") as client, \
             patch.object(faceanalysis.Image, "open"), \
             patch.object(faceanalysis.ImageDraw, "Draw", return_value=MagicMock()):
            client.detect.return_value = [face]
            faceanalysis.verify_faces("first.png", "second.png")

        self.assertEqual([call.args[0] for call in client.detect.call_args_list], [b"image", b"image"])
